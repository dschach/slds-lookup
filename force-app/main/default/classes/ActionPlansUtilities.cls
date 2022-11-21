/*
Action Plans v4
David Schach 2022
https://appexchange.salesforce.com/appxListingDetail?listingId=a0N4V00000Gg6NVUAZ

Copyright (c) 2022, salesforce.com, inc.
All rights reserved.
SPDX-License-Identifier: BSD-3-Clause
For full license text, see the LICENSE file in the repo root or https://opensource.org/licenses/BSD-3-Clause
*/

/**
 * Utilities class - mostly describe methods and constants
 * @since 2022
 * @author {@link [David Schach](https://github.com/dschach)}
 * @group Utilities
 */
public without sharing class ActionPlansUtilities {
	/**
	 *  Check if we are in a managed package - if so, return the namespace prefix
	 * @return `String` The namespace prefix (`LabsActionPlans`) if in managed package
	 */
	public static String namespacePrefix {
		get {
			if (namespacePrefix == null) {
				String[] parts = String.valueOf(ActionPlansUtilities.class).split('\\.', 2);
				namespacePrefix = parts.size() == 2 ? parts[0] + '__' : '';
			}
			return namespacePrefix;
		}
		set;
	}
}