Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3235606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X0BhMHq5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63DB110EDCC;
	Thu, 10 Dec 2026 20:21:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D342B112E95;
 Thu, 10 Dec 2026 20:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796934079; x=1828470079;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=ny6f6k4/1Mzt+lRkfNTv9S+u5VAKsfE+b7cmvEwUbdg=;
 b=X0BhMHq52/4gix6FkjiCOCDsxuyqC+xfZpfUtQmISyh8gWpJo3D2SSAa
 hijwZ53XFk2vmlCeZq/USSGSQ8WLH/WB1UL4fJuvZNcBKK1wWKEjiW1Ai
 eT23+DXwL9Ne9TRcGMn+zfQ3rwcORCfiErAbLj9DJsoP6usWF6ZppArWm
 QM6qTAGyhJNyyNwIkb1hoE4Nn3A1o48PzsPT6GSpZwvaTahy1oWAcHWY1
 EL3CbxLjGEBIvLZvisFiQgQBrdYyIfGazzk6VQh+dBW0CZjbWn74LqLCG
 uZrH42jVXA49Nb4WemMP8WavyLRXpVIIVK3GjCPfd0vnF/GXZFB2aIiR1 A==;
X-CSE-ConnectionGUID: YkaCQpk+Tw6Ry4NVfumYyw==
X-CSE-MsgGUID: V2/YjR8lSXi9HdXj6SUeaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5930168"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5930168"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:21:18 -0800
X-CSE-ConnectionGUID: 0bsTpkH5T1SZCbCTc9XxAg==
X-CSE-MsgGUID: phW52foDSOOUzFgCdKtEoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17641478"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:21:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:21:18 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 12:21:18 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.61)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:21:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kojJXJzMU9a2kLKxfN1Ef0uzzXGYag2WAlFyQFws7rxe1ADHSEJNcgudj40NE1hNZoaBPlwoWL3zV5KgQ4OO+b5bA+wkZ+MVgGwUnBxs+m07Kio5FrKrqEd8d20XgAOY7m2yZ/99SS5OCFkEriqCPBPg9G5O8XNt6zfiq65asxMJPXN74kxX0Bnl1Tg85upcnxKykda9cJhqWU+hBHNzcmE8FeQumqOF6a00vji8/qLVEyZhUlEsII6hpRWJicg0wMp8EeNabmat1f0sZL4c3t6N/XiDUw2o1upg1l6VGbly+pGWyM68WGLB/7sbELuvV+NfBSvd14jTICBqSqkZAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ny6f6k4/1Mzt+lRkfNTv9S+u5VAKsfE+b7cmvEwUbdg=;
 b=Mb2F1yMOZkVIpCOX0ow1170T3Q3B0rEgwpSBGqzLm6FEstcwfx2BSE5v6hWWNze018cRXh6SOSiSOJy3t+O8e732n4mR+baeK7gEdcVW8gGtlyQyaZ/9bftwlNgaNVDW3EntGARNmQ2tqCk6rJSgRIuBqDbRbYiJ2gAVoL1i6wx9yBII8hV7sC1vckAfzalJ+alnGdMfLL0P6iJ97dtnrggebm731eBYiIc81V7WzMpFnNV79CS3jhkL5sPVto7x8jOYkNSbtJW7Nh78lqDqroSDoTwBfCL97i0gpRCGOl6LcBnSN+oNsxtbyJEK5FV8/dp9S+e1ayVqzdoaODG/PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from EA3PR11MB986640.namprd11.prod.outlook.com
 (2603:10b6:303:309::14) by PH3PPFA07D87DA6.namprd11.prod.outlook.com
 (2603:10b6:518:1::d3e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 20:21:12 +0000
Received: from EA3PR11MB986640.namprd11.prod.outlook.com
 ([fe80::3730:4166:198a:d33a]) by EA3PR11MB986640.namprd11.prod.outlook.com
 ([fe80::3730:4166:198a:d33a%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 20:21:12 +0000
From: "Souza, Jose" <jose.souza@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Vivi, 
 Rodrigo" <rodrigo.vivi@intel.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "Landwerlin, Lionel G" <lionel.g.landwerlin@intel.com>, "Palli, Tapani"
 <tapani.palli@intel.com>
Subject: Re: [PATCH 0/3] drm/xe: Add query for the applied workarounds
Thread-Topic: [PATCH 0/3] drm/xe: Add query for the applied workarounds
Thread-Index: AQHdiC5AYegafkbenku20z7cHxYL7LdWt54A
Date: Thu, 10 Dec 2026 20:21:12 +0000
Message-ID: <0038755e61fc082fcbe6fcf88e39bd112265e6cd.camel@intel.com>
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
In-Reply-To: <cover.1796855765.git.rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EA3PR11MB986640:EE_|PH3PPFA07D87DA6:EE_
x-ms-office365-filtering-correlation-id: 43ce5a22-b78c-4f51-b131-08df56fb225d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|11063799006|5023799004|56012099006|38070700021|22082099003|261022105027099003|261026140227099003|261021121427099003|260925022911599003|260925021911599003|260925021311599003|261009223027099003|261028144727099003|10067099003|261102123227099003|261021123027099003;
x-microsoft-antispam-message-info: jp6y3jGwbYzBXujg8ZWsgYOhwNbDRQsxuC8GJ5Dqq/ODd2knXfqkoplYYriiLTlC3Toyw88UsfrTKs9hggeczZqSNbkCL+h3R1OY1Ow2IBpIhK9gV/zpMhE1Fvg9U5nrr/ZQaTJ2hB+dVPLUdKRniz0RHiuv14QgsPn385v0cC9sGCx4de+0CjRXUkTU0nrd7bZRHzgtCdQ4dBgFJQHyelcau0sO6sAWwMDP7KYpKnVyoSGz0LiEPz4nzMPR0tiUUizoSFMuQbf40M/i8Bto2lc4MAEyw4iikShNGoiBUMGfIkqRL2QXuvJXJCt5hqQGzC8ncNiNstIvZ8NdUaaiNQ6U+2DmSIentTLzv9fdCUlbDSn9eK6wagA3+YP0y9tuPY+mOuwOI2DXYfOIHKfyaSmxvpIrpgV+bH3Lry2AdOMzCoRhsMCutGMPcoY5jqDcvzCy1oU+5tWjgC3C/vi1YNdBFgZXkkw5ujcuFJPk4t9Kz/qWpma0tXswoD/VzxqA04LlSCrpbWlY0SHixkp3Ytrk0PIFICPw5zijsxwRTJMO1DvCxmEgS6KgOQIDdKUMxjBVFB55vQN0HslJ75SVWgJEZx/PH+JohqBngdjgIoy35TxgwLOhR1HTlV1cm6/st4imvQ62zdQlln3nt+MPz73TesHbdwqEdMTXmdlBEAk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EA3PR11MB986640.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(11063799006)(5023799004)(56012099006)(38070700021)(22082099003)(261022105027099003)(261026140227099003)(261021121427099003)(260925022911599003)(260925021911599003)(260925021311599003)(261009223027099003)(261028144727099003)(10067099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WmlrL1o4NFREek9JZWJGVVhCdDB6UDdpaWlXdWJ6SzVDUnVQa0RxMEtyS3BZ?=
 =?utf-8?B?blFmaDdmcVJ6YW5NczBnSktaYnFmTERnWUkyMTFLelJBdi9lQmxhWCt5aTIw?=
 =?utf-8?B?czVFcER1OTU1a3FwMm8zWEhvcDVsWC9ZV3I0YmR4NDIxR1hiOWlOck41ejF6?=
 =?utf-8?B?VmtFOEtrYVBIZHA4K2ZBTzAxRWhvNmNhM0VoUGpiNWtBS29Fd01lUVhpSlpl?=
 =?utf-8?B?SnJKdE9VZkE5Rlp4cGw0THN1QUovVjIxUTdscHJMdi9Odi9UM2VialZDQXBT?=
 =?utf-8?B?dG5DTXJUaytWbEhIUVRwMG1sMHM1aHpkQU5WQjF2VXhOdkVHcU44d3ZLVnU3?=
 =?utf-8?B?VlVpeWhzeXNlUS9vK280eDBCTWNiVS8wdUFiTERpOXFpanlHeWhjTys2TWJF?=
 =?utf-8?B?aEhpUm5GalR0ZzcvRkp5eGhLaDNlSzRHblBVcitTN0tycE5YVjVxbDlCTTJU?=
 =?utf-8?B?dFVub1pQUmNxUHFqaWxpQzFzamYyUTlOL29LYkhlVlFJc1A4RjRxT2RLbXlH?=
 =?utf-8?B?K1FZRFRQTzJOeERjaWZ0dCtIcitsK0xDSXJYdUd4dUJZZHpybE91TnpFQ1Ar?=
 =?utf-8?B?ZUFNZloyQmU4VUo1cjZxSkRYMmg3OGNrdFBVRWx2Y1dVV3RxR3BPbXNvTlNX?=
 =?utf-8?B?ejYrS2V6YjBTMUlBbjc0a2dlMGEwUmw0RzBNNmtVajZSWjhabWtRMDVHVnFy?=
 =?utf-8?B?cUVrSmlsL0U1RDFHVktCLyt3Q3RNOHBldkgyckMzZ050dmFqdDlxU0J3cTVF?=
 =?utf-8?B?azYzQllFTi92VzEzTE9yNVRQOG5MTU5EcHBBS2d4NUI4Sm93cFhDVzdENURy?=
 =?utf-8?B?RWZyYUlDQ2ZoVDc5SnJJdDBWSlNiOWhTV2U5L3ROelNkVjRVSXkwN0llcUZP?=
 =?utf-8?B?N1hTZ1lLaFQzQTVXN0NzMzdzTjlnR0ppQkhCR001WVdnRFhGQkRZWTZkY3c3?=
 =?utf-8?B?WUFibmE4RlJKUjlFNUxCNSsxRU85QjFKWHUrOXdwZWhJa2FmS2N1andNS0I1?=
 =?utf-8?B?Uy80MG9ReWpoakFFbEYvdDhpeEU3RmpTdk9sejlDamd3clFIQ3Nia2Fhb3Jx?=
 =?utf-8?B?TW91bGEwelpWam1nL2VISlhsc1d3MGFZZU9NSi9Xc1UySjE0dDB6VVdvd083?=
 =?utf-8?B?UFViVkJHWFpxcU0zbnY4c3VHYyt5NnQzUzY0OW9MbEZqeXBIK0lXdGs5YU9W?=
 =?utf-8?B?TTh5UVRlZnJzNUZ6S01DQ09rb1dCaXJQUVpzWkZmaGo4SnJ5ZC9nbTJhMmtk?=
 =?utf-8?B?a1duYkpYOGw5d2pldnR3bDRCT1I1aUdQRGMrWktyemVxbFVMc2xHTzB2YkZP?=
 =?utf-8?B?a2MzTklrYUk5cDgyNVAxd3E2S3FSWFduZVpoRUVvakJqNkJEdzgwQXZIRTI4?=
 =?utf-8?B?eWdOR3hPejdGQk0rYU9RQkFtTXVpdC9ReEhrSE80WkIvRy9uQTkrNnoyVTZG?=
 =?utf-8?B?L25vY1RtNTZVV1VVczJic090MmNOTHNDMWl1a1NIQmU2YXdsdkRzd1lUeXgx?=
 =?utf-8?B?Z3lSNlFzSXY3Z1hlYUJiS2l6aTh0c212OGsyamlPMTF2Mlc0QlovL0VaaUlr?=
 =?utf-8?B?bitEbC9GeXQvMFZ6d2FMNHhmaE9SMlNkcWlYNE8zbTE1TmVWd2hxY0x0UXJj?=
 =?utf-8?B?MUUzMmI2Ylg4S0lTYzIzQi93SjFrQmFMNEJMTlZNaklwN29ydmJ6WUdHSXFw?=
 =?utf-8?B?UGt6Y1k0cE9oMGZpcXU0a1VENVFIT1FFMzhBMmFoK1ZYVmY4Q2l6RUc1NmRX?=
 =?utf-8?B?UXFxUTZoSjRCTExENzg3dnFjRGtkWWRzNDh1cjFoeWVvVkFhL1BMMXBpNlkv?=
 =?utf-8?B?d2tPRHZvbmpnS2Y2Z1pSVHl4bWFOWmczd0c0NDZvaWVoVnpqdm1BUUZGMFBO?=
 =?utf-8?B?OG1mM3JUTTlIVlk0ZkdHNVRZVjBtU1VsZUZVQytjRnZXcWVwOWZkY25oSk5K?=
 =?utf-8?B?NmFpY2QyVE5ycDVaYlpVeFQ5SGIzSmNwYTg0cmZzbmYzUmZiZWRkeFRYbk9i?=
 =?utf-8?B?V2ZiN29oSEZ2SXI1WnFnWldQTVgwU3pWRTQzZjZYMWxwQXNIVFk3T1NselZY?=
 =?utf-8?B?K3dKOTB0TjQvckQ0VW1jcGl6QW1oYVFYVmdYcEhPWXo4RFM5bTV1VXZsK2ts?=
 =?utf-8?B?R3JkZXB3QnIrc1BwakZJRkhXOGsybWxKcGdDWnArS3dlMjRuNS9MSnlJRGRP?=
 =?utf-8?B?SklBU0ZmUkpjUkpXOC9jTk4rSmVIbkVqdkM4WmJUdnBOL3pRRHpCYjZlemhk?=
 =?utf-8?B?MlBZVGJsUnZJVGJXaHJKNXhJd1MrUXByclV4ODlKTFl0U0RiNWpnSjlpQTdq?=
 =?utf-8?B?RjQ2bExUeG9FYmNmdTFKZVZ1QlFnUzZrbVNPYktWWFpBRVNHVDh5dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <5EFFC1674E85F64B975FDB448050F687@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: krjiTLkYCHeL7OrOCjJQXerXhDywdhGaCTxPEs6AzzcPxMSIP58JodL9K7cYUo5uTAdOGgEUocmGZtU08pfjCtu57Rj5cOG7ra4sPurmp17o6XrSU6tF3bmrKdRXPUjXrwh/O74KukGJrtpKAs8jlqQek68tT4R94z5ZgoQHiJQhC+BJF/NCa75A6eVfFW7B0+zxDir+BTC+dhH7vUiHBI95HOmZ136gUP/FOB/9MCsbj9o6DQ8Yg8P8Ux93FtT0pfNDgkbdgmKWvY7yjhPuKPjcnsifcjeW3ToyxWEaegFiQx19kR/ZaxWeN1BLacCR1FFGANtHtExq/rOah7lr7A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EA3PR11MB986640.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43ce5a22-b78c-4f51-b131-08df56fb225d
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 20:21:12.1033 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5KeP+UK6MDT2s6taWDR9KIUV56cbJ7cVvByX8l8AtTWc4n0pAbYBiKDw5w+wCch0fYPKbA+v2xITpIA/TRBfxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFA07D87DA6
X-OriginatorOrg: intel.com
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGNoYW5nZXMgdG8geGVfZHJtLmggbG9vayBnb29kIHRvIG1lLiBJIHdhc24ndCBpbnZvbHZl
ZCBpbiB0aGlzLCBzbw0KSSB0aGluayBUYXBhbmkgb3IgTGlvbmVsIHdlcmUgYW5kIHByb2JhYmx5
IGFscmVhZHkgaGF2ZSBpdCBpbXBsZW1lbnRlZA0KaXQgb24gTWVzYSBJIHdpbGwgYXNrIGFyb3Vu
ZC4NCg0KQnV0IGFjayBvbiB0aGUgc2Vjb25kIHBhdGNoLg0KDQpBY2tlZC1ieTogSm9zw6kgUm9i
ZXJ0byBkZSBTb3V6YSA8am9zZS5zb3V6YUBpbnRlbC5jb20+DQoNCk9uIFdlZCwgMjAyNi0xMi0w
OSBhdCAxNzo0MCAtMDUwMCwgUm9kcmlnbyBWaXZpIHdyb3RlOg0KPiBTb21lIHdvcmthcm91bmRz
IG5lZWQgYm90aCB0aGUga2VybmVsIGFuZCB1c2Vyc3BhY2UuIFVzZXJzcGFjZSBjYW4ndA0KPiB0
ZWxsIGlmIHRoZSBydW5uaW5nIGtlcm5lbCBoYXMgaXRzIHBhcnQsIHNvIGl0IGVpdGhlciBhc3N1
bWVzIGl0IG9yDQo+IGd1ZXNzZXMgZnJvbSB0aGUga2VybmVsIHZlcnNpb24uDQo+IA0KPiBUaGlz
IGFkZHMgYSBxdWVyeSB3aXRoIHRoZSBpZHMgb2YgdGhlIHdvcmthcm91bmRzIHhlIGFwcGxpZWQg
b24gdGhlDQo+IGRldmljZS4gTWVzYSB1c2VzIGl0IGZvciBXYV8xNDAyNjc4MTc5Mi4gRWFjaCBl
bnRyeSBoYXMgZmxhZ3MsIHNvIHRoZQ0KPiB3b3JrYXJvdW5kcyBhcHBsaWVkIGJ5IEd1QyBjYW4g
YmUgYWRkZWQgbGF0ZXIuDQo+IA0KPiBQYXRjaCAxIHRyYWNrcyB0aGUgd2hpdGVsaXN0IGVudHJp
ZXMsIHNvIFdhXzE0MDI0OTk3ODUyIHNob3dzIHVwLg0KPiBQYXRjaCAzIG1ha2VzIHN1cmUgbmV3
IHdvcmthcm91bmQgbmFtZXMga2VlcCB3b3JraW5nIHdpdGggdGhlIHF1ZXJ5Lg0KPiANCj4gVGVz
dGVkIG9uIEJNRzogdGhlIHF1ZXJ5IG1hdGNoZXMgZGVidWdmcywgdGhlIElHVCB0ZXN0IHBhc3Nl
cywgYW5kDQo+IGlyaXMgYW5kIGFudiB1c2UgaXQuDQo+IA0KPiBNZXNhOiBodHRwczovL2dpdGxh
Yi5mcmVlZGVza3RvcC5vcmcvbWVzYS9tZXNhLy0vbWVyZ2VfcmVxdWVzdHMvNDcyODENCj4gSUdU
Og0KPiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yL2NvdmVyLjE3OTY4NTU3NjMuZ2l0LnJvZHJp
Z28udml2aUBpbnRlbC5jb20NCj4gDQo+IFRlc3Qtd2l0aDogY292ZXIuMTc5Njg1NTc2My5naXQu
cm9kcmlnby52aXZpQGludGVsLmNvbQ0KPiANCj4gQW4gQUkgY29kaW5nIGFzc2lzdGFudCB3cm90
ZSBtb3N0IG9mIHRoZSBjb2RlIGFuZCB0aGUgSUdUIHRlc3QuIEkNCj4gcmV2aWV3ZWQgYW5kIHRl
c3RlZCBhbGwgb2YgaXQuDQo+IA0KPiBSb2RyaWdvIFZpdmkgKDMpOg0KPiDCoCBkcm0veGU6IFRy
YWNrIGFjdGl2ZSB3aGl0ZWxpc3QgZW50cmllcw0KPiDCoCBkcm0veGU6IEFkZCBxdWVyeSBmb3Ig
dGhlIGFwcGxpZWQgd29ya2Fyb3VuZHMNCj4gwqAgZHJtL3hlL3Rlc3RzOiBDaGVjayB0aGUgd29y
a2Fyb3VuZCBuYW1lcw0KPiANCj4gwqBkcml2ZXJzL2dwdS9kcm0veGUvdGVzdHMveGVfcnRwX3Rh
Ymxlc190ZXN0LmMgfMKgIDUzICsrKysrKysrKw0KPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9k
ZXZpY2UuY8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqDCoCA0ICsNCj4gwqBkcml2
ZXJzL2dwdS9kcm0veGUveGVfZGV2aWNlX3R5cGVzLmjCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqAg
NiArDQo+IMKgZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d0X3R5cGVzLmjCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCB8wqDCoCAyICsNCj4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfcXVlcnkuY8Kg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzCoCAzNCArKysrKysNCj4gwqBkcml2ZXJz
L2dwdS9kcm0veGUveGVfcmVnX3doaXRlbGlzdC5jwqDCoMKgwqDCoMKgwqDCoCB8wqDCoCA3ICst
DQo+IMKgZHJpdmVycy9ncHUvZHJtL3hlL3hlX3JlZ193aGl0ZWxpc3QuaMKgwqDCoMKgwqDCoMKg
wqAgfMKgwqAgMiAtDQo+IMKgZHJpdmVycy9ncHUvZHJtL3hlL3hlX3dhLmPCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8IDEwMw0KPiArKysrKysrKysrKysrKysrKy0NCj4g
wqBkcml2ZXJzL2dwdS9kcm0veGUveGVfd2EuaMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgIHzCoMKgIDMgKw0KPiDCoGluY2x1ZGUvdWFwaS9kcm0veGVfZHJtLmjCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzCoCA0NSArKysrKysrKw0KPiDCoDEw
IGZpbGVzIGNoYW5nZWQsIDI1MSBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQ0K
