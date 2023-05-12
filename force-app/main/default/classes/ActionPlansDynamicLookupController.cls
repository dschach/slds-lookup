/*
Action Plans v4
David Schach 2022
https://appexchange.salesforce.com/appxListingDetail?listingId=a0N4V00000Gg6NVUAZ

Copyright (c) 2022, salesforce.com, inc.
All rights reserved.
SPDX-License-Identifier: BSD-3-Clause
For full license text, see the LICENSE file in the repo root or https://opensource.org/licenses/BSD-3-Clause
*/
@SuppressWarnings('PMD.ApexDoc')
public with sharing class ActionPlansDynamicLookupController {
	private ActionPlansSectionHeaderController headerController;
	//public String objectName { get; set; }
	public ActionPlansDynamicLookupController() {
		headerController = new ActionPlansSectionHeaderController();
		//headerController.objectName = objectName;
	}

	public String objectName {
		get {
			return headerController.objectName;
		}
		set {
			headerController.objectName = value;
		}
	}

	public String getIconURL() {
		String iconTag = headerController.getObjectIconInfo().get('iconTag');
		//String objectIcon = getObjectIconInfo().get('iconURL');
		//String iconStyle = getObjectIconInfo().get('iconStyle');

		if (headerController.getIsCustom() && iconTag != 'record') {
			return '{!URLFOR($Asset.SLDS, "assets/icons/custom-sprite/svg/symbols.svg#' + iconTag + '")}';
		} else {
			return '{!URLFOR($Asset.SLDS, "assets/icons/standard-sprite/svg/symbols.svg#' + iconTag + '")}';
		}
	}

	public Map<String, String> getObjectIconInfo() {
		return headerController.getObjectIconInfo();
	}

	public String label {
		get;
		set {
			label = value;
			uniqueComponentId = label.replace(' ', '').toLowerCase();
		}
	}

	public String setField {
		get;
		set {
			if (String.isNotBlank(value)) {
				setField = value;

				List<Wrapper> results = search(objectName, fieldApiNames, displayPattern, null, value, filters);

				if (!results.isEmpty()) {
					displayValue = results[0].displayValue;
				}
			}
		}
	}

	public String uniqueComponentId { get; set; }
	public String displayValue { get; set; }
	public String fieldApiNames { get; set; }
	public String displayPattern { get; set; }
	public String photoValue { get; set; }
	public String filters { get; set; }

	/**
	 * Remote action method to send list of records
	 * @param  searchText
	 * @return  List<Wrapper>
	 */
	@RemoteAction
	public static List<Wrapper> search(String objectName, String displayFieldNames, String fieldsPattern, String searchText, String recordId, String queryFilters) {
		String query;
		List<String> displayFieldNamesLst;
		String photoFieldName;
		List<Wrapper> results = new List<Wrapper>();
		String finalQuery;
		String photoToDisplay;

		if (String.isBlank(fieldsPattern)) {
			fieldsPattern = displayFieldNames;
		}

		//prepare a where clause
		displayFieldNamesLst = displayFieldNames.split(',');
		String whereClause = '';

		if (String.isBlank(recordId)) {
			for (String fieldName : displayFieldNamesLst) {
				whereClause += String.isBlank(whereClause) ? ' WHERE ' + fieldName + ' LIKE \'%{text}%\'' : ' OR ' + fieldName + ' LIKE \'%{text}%\'';
			}
		} else {
			whereClause += ' WHERE Id =: recordId';
		}

		String filtersClause = createWhereClauseFromFilters(queryFilters);

		if (String.isNotBlank(filtersClause)) {
			whereClause += ' AND ' + filtersClause;
		}

		//add Id field to field names if necessary
		if (!displayFieldNames.toLowerCase().contains('id')) {
			displayFieldNames += ', Id';
		}

		query = 'SELECT ' + displayFieldNames + ' FROM ' + objectName + whereClause;

		if (String.isBlank(recordId)) {
			finalQuery = query.replace('{text}', searchText);
		} else {
			finalQuery = query;
		}

		System.debug(':::QUERY:::' + finalQuery);

		for (Sobject sobj : database.query(finalQuery)) {
			String displayValue = fieldsPattern;
			for (String fieldName : displayFieldNamesLst) {
				String fieldValue = sobj.get(fieldName) == null ? '' : String.valueOf(sobj.get(fieldName));
				displayValue = displayValue.replace(fieldName, fieldValue);
				if (String.isNotBlank(photoFieldName) && sobj.get(photoFieldName) != null) {
					photoToDisplay = String.valueOf(sobj.get(photoFieldName));
				}
			}
			results.add(new Wrapper(String.valueOf(sobj.get('Id')), displayValue, photoToDisplay));
		}
		return results;
	}

	private static String createWhereClauseFromFilters(String queryFilters) {
		String filtersClause;
		if (queryFilters != null && String.isNotBlank(queryFilters)) {
			String replacedFilters = queryFilters.replace('\\', '');
			filtersClause = String.join(replacedFilters.split(','), ' AND ');
		}
		return filtersClause;
	}

	/*************************************************************************
	 ******************************* WRAPPER **************************************
	 ****************************************************************************/
	public class Wrapper {
		public Id recordId { get; set; }
		public String displayValue { get; set; }
		public String photoUrl { get; set; }
		public Wrapper(Id recordId, String displayValue, String photoUrl) {
			this.recordId = recordId;
			this.displayValue = displayValue;
			this.photoUrl = photoUrl;
		}
	}
}