Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C92606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ll5xTVES
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D87DD10F14B;
	Tue, 29 Dec 2026 08:02:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B234010E832;
 Tue, 29 Dec 2026 08:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798531349; x=1830067349;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=15hXnAFStuVtKxRnoKrDycwAnLE08Qd8rdtdyj7oD+g=;
 b=ll5xTVESEWkirjKV6NkV8u48A/NJcRMA9a4ldQgdypRu6uQZ6PxlVvR6
 Al8nH41ML2lMMeSgcdl5uJEsgVg4qrXxve7uMc/VFnKChNoLx4OpJGLK+
 T8RYG0g9m3k0u0o/jHU9EPx8kc5ZFQjvfaCcksCmSSnoATucPffd7nc3U
 TZHQF22DNpYrxRD87BTMSAKUHgzGuWnKFVo4NV6YHIvzXKG7pTvF5BLjb
 BajGYfScuElu4To7BkSsgNkrHvRPdQj0UbNo0FDXXZCVdtw79ZxZUCcNa
 lKaOA9IbGRXi6TbBKGlRpumFDL/TzJ8MlWO6mg1ey99D7VDR82Mn9AACu w==;
X-CSE-ConnectionGUID: UrKw+zKsQuO78ajAegseaQ==
X-CSE-MsgGUID: 4NJfeKZTTpWmUvEGXw36OA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="2210135"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="2210135"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:02:28 -0800
X-CSE-ConnectionGUID: OYXfbPpXRZ6rrfl61AardQ==
X-CSE-MsgGUID: TDnb0PNST+y687DMNQ8rXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20296540"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:02:27 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:02:24 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 00:02:24 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.14) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:02:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kt5G6HQ4retfDVhaDSNj0DoZrMYoCBo3cS5IH3MiuB1FQI/zW7SVuCisVK1L8k1zp0J7lTDSGoW6JYk51O+wAtFhaizJ4t+/E7QZCVuATVwPderGiSlCah+grEyXA5ucuIBriFNxDV1vhkBSFJT/gono0pHI2CSvEFTYbnYNd6gXAFmvbdAD1jhT6f1rh9fIlxewmUvIFoQEQKn54eAsjMzZa9XPDlVOJN8WqPes34XEdxyNFj+zANAGVQKsr+AuXTbAvjXhO99ELHD62WyF92eOMv6XoDwHlCW+x0qROAyDkorXj7jVIEdeovs9wQYJ7hhpPJv0X4tMCHgl1NRPLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=15hXnAFStuVtKxRnoKrDycwAnLE08Qd8rdtdyj7oD+g=;
 b=kVj8V9jTwgeLzZiF48v9A8Ci8dClcFIMus0xlJPaKHJRSKHwc0O0qe0r3ogl0FPW4rOTdoVN6m/kSuxAtBTl4Y0VqJo5n+jUV7AYKN3bw3vnLIg2RjahLFUusWY4P3s2sOWoWNshV0DDHkrxQPmjLWxlDDI1mf5dxzSx5eEGUkRYdewiI+2KdhlG84RxLf8GNu0Qu/TeAzffnuQZovR3CHzA/f85875jxx8aSEqyVzMHCC32N1tEqOg+TKoUEtg6nSWZbyOInvb4T/ybWbGOtey9esj8bVFLVolSOuKmNE+Ns6nl1ucx5a49NTcO0yW7zAyvNTzYMSlGN4gbfmWo1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by SN7PR11MB6852.namprd11.prod.outlook.com (2603:10b6:806:2a4::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 08:02:16 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 08:02:16 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 12/19] drm/i915/dpll: Add a hook to query if a DPLL
 state has SSC enabled
Thread-Topic: [PATCH v8 12/19] drm/i915/dpll: Add a hook to query if a DPLL
 state has SSC enabled
Thread-Index: AQHdk4WEAD8VV7u8u0+VFktkRQnRardr5vIAgAfHrYA=
Date: Tue, 29 Dec 2026 08:02:16 +0000
Message-ID: <SJ0PR11MB5039639E0929C4A2E7E8EDBFBA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-12-c193173c6215@intel.com>
 <sashiko-outbox-287110@kernel.org>
In-Reply-To: <sashiko-outbox-287110@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|SN7PR11MB6852:EE_
x-ms-office365-filtering-correlation-id: 8c7c358f-a7e2-4c53-544d-08df65820e23
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: uFB1xuATshOKE5eugWAKqbz+uYX0Y2JItbWuXxlqY6pV+2ox2TOw8pzsFfcBio9uPe5AQOCCOU7yeMfsNCOyHh2Sy4So4VvTlL7Ph+yy/55kCqdlvduC3juiX5rGiJB7se9HE+HZSWWzu+PLZAfP8QRpHb9mkR77ZmoOijNe+96cwAK67FY1jPR5g6fQNHzQ6T8uC0/3xZrivEN82Y9MNTKa8Zf6rCLJn6kWePoP+BfbLqEkC695/ajM+0S4O26dR9ktTWeaBHHzASfnxsA06MkO6Yj9c3NrtxlAXb8IrZieY9IAsQgUJbONLt/mXctqzK3ZMI/go6HoGvapMCVw2LL32guaqs1oxpvl4g6uhLy0n7WBYlzkpMfVBoMk/ZlTzyUbnyPnDSr+6bTpSHUAWtE7ob0v5hllf82WErhcjZQuVH1jIiKHmG2ueSIitXsccQm5RXvEr6xSKdje87O8O30gnEAoROMNRCdFV3eAuJfKIsg5ECnxMOxBqkZPmcq8xZbhG17HK4QQS30roBrEHNDHbFkP5ikRCOnMhjN/ymNmHnvvVI0jJYyOo1/lnP+zqpZ//hsDwshHCUde+JBWmH5Q5Wr/w26BK+qKnNXZl14T33g8zRzjkT0stlqobYlR+uK0Ek7fmkddhQS24FwrB4F68RCzTpG1FxRl9qqKbnXyQy5k2Oxr2ON7cW1LAd9Jrhdn0aM7L8CBu2m1dxSGIGTdlsSaN1Ha+yS8oXp3QYE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?b0FRVldHdWE2Y3pCQkRQTGNyU0hmU3VjenltVjRGY05BT3U1NnNvZHlabDd3?=
 =?utf-8?B?bGhJUEZHOWJqR3pxaW5nVjVJS2ZLMmtjZTlrSDFTYm5DVGdOZllBTFg2SmR2?=
 =?utf-8?B?YkpNc1NmMzVJT2I1QmF3NHMrMVVrMmV3U2VlemR5cFp0Y0x4ZlluWGUzN3Fk?=
 =?utf-8?B?VWNJVDhCb1Q4c1FNQ1NRVHVTUHhveTg0YUtzQVdUQy9ZRnpYQ2xWSkJ5MXZ0?=
 =?utf-8?B?Q1cyRmszK0JBa0tBcDB5UEtUelJZc2VMSUZFcVQ2T1l6SS9FOTRRMm1vQUlK?=
 =?utf-8?B?SXdsdksxOEozcHhLcHdZV0M2aXlzOVlLTm5OSCtDQ0EyOFVFRFQ5R3c1SVQy?=
 =?utf-8?B?QXd3TUg2RzJGV3AzYkJoaTJQV0U3ODR3Q0Z0a3dqSE0zZVZXWFllTHg0Ynhw?=
 =?utf-8?B?YzVuaGYvYXp0OUJhdlJYVkFEV1EvWDIwTWNkTEdtNGs4ampqQi9wd0FqZVRZ?=
 =?utf-8?B?UHp4RnB4ZHd5ZUpJV3JXWFpDNUQrb25QM2FwOWJUaGdoQ3k4N1d1V3VNNW5R?=
 =?utf-8?B?Umx1TGE5UTZ0ZlUrQ1ZZak5Sc2Z2OW9xU0NkQmFqZGJCL1JrMUZuQUFrMWwr?=
 =?utf-8?B?WS9MaTZJWkxpZ3RvWHIzclVCbjFpWFZ4N2s0aWZQQnlVRWVORVpXakJ4RFRi?=
 =?utf-8?B?a1M0cEM5aVdkQ1d3Q3BLc05tZi9rcmFyWjRTdFhXTHprbU1nejU5SWhBOXpn?=
 =?utf-8?B?ODdJQ1RXYjhxaFIxTWxDN2w2WlIrNk9xd1B3YnZJZ3JNQi9Idno3MlI4Z1V0?=
 =?utf-8?B?THJjbCtpVk1tNGtvdWlEalFkdWxtZ0d4Q05CRVR4ejMrQ3Frd0F3dmJqNzc4?=
 =?utf-8?B?QlZIMkdaQjhlRUxMbUoyQkgwWlo5YkorLzJvR2NHdHFPSXZkcE4xU1ZLMy9N?=
 =?utf-8?B?emxqMzZ6cWdNY2haQm56TkRPckhXUE9zWjBqL0oxZ3NlYlpKUExYeC93MldE?=
 =?utf-8?B?MGZvR0FuTkRCM1kvQy84ajBSYWx1ZHY1bVNkTG5LK3loT3VuL25TdndNTWhk?=
 =?utf-8?B?SFB5UU9oclhBN1FMdG9hYWVuYlZuaEpCRFNTdURnVS9sdlRlaWM2RiswQ1RX?=
 =?utf-8?B?Wjc3OUwxR0tXWXRpU29YdCtkRzhYa3pSSXZzMEV3R0pNTTRjSTduT2FlZ1h5?=
 =?utf-8?B?MlZqMnFIVUVaclozUVhaRWxjQ0pwWUxibFI4b3ZaRUg1cG95U205QW1QM3BV?=
 =?utf-8?B?SWkxSjltbTdPQnpaVE82QU8wTjhDckpnSGxHckJsT3VRaW1rL0JqQzlOZGxE?=
 =?utf-8?B?SzN3TXBzVmszWk9meVdMMG1qT0hFd2VrVkRudVJaWHRxRkRVa1Q5eE5WS1N4?=
 =?utf-8?B?NmVyZGFoWlA0MlZkK2tVU1BQc2o2cmZGMzRISU5Db0M3UnQyOFo4dzRIL0pH?=
 =?utf-8?B?dXhwcnBwNUp1UXpCVGxZOFhxNWcwbEpUa05La1I3dHJXcWdxTE9DK0N0NEF4?=
 =?utf-8?B?aGNBYjhZc3h2aGVkTU81SjZmcVRKWTdoSUhxNlErcDJMRjBKSFJzOXB3aVhq?=
 =?utf-8?B?TzNGUlMvZTBpZ2huNHZDdFlqc2xKV2lZU1paUmJHekQ1eVowM21DNU4ydFNv?=
 =?utf-8?B?Z25naGUrVGRyTjk5NnpjTml6dDFjUTdFQ0xRK0YwUGtWQTZZa2h5bWdScE9q?=
 =?utf-8?B?SnRwSDN0M2hyTjBhVU9mcWo2dWtjdGNPTWRMM3JnNzZsUFQwWXd1RmxhSXF3?=
 =?utf-8?B?REJUaUVRUStrRnVYb3ZJeStFejMzUTJUZHJBK21KUkpYZEx5elIwNk5wa3Jm?=
 =?utf-8?B?RWMyWHF3azVPa3Q2SFFHdnRMMC9aditlSHlPL3pZY0todjM3cVZYN1dCbDQ3?=
 =?utf-8?B?V21la3JFSWJhSFdLMmkyM2JsWVNOcG9wZEdtUzdIMTVsM1ZYcmFPdHZZdDNF?=
 =?utf-8?B?WjU5aW5wTHpGa0NFT1J2VEIvZUd5bGdQN1Z2L3RQSUhQa1p1MElPOUdlYVF2?=
 =?utf-8?B?STBOSGNTbWoxaW9oNzlFbjZvV3hFUEcrUWdtT3NWUnJHMFhoM0hQekJxS2hE?=
 =?utf-8?B?aTJXQ0REMTNvWTdTTVVXSE9Pb1M4bElkbVRiaTAveUpWNmF0eXJvYkFoWEZ0?=
 =?utf-8?B?aVdkWmhla2tXN1kyQ0tXYlJmellUUkxzTlpoNXlnb2lHdnVZNEJ6THlYcjl5?=
 =?utf-8?B?TjVtYUU0YXFJSWdLN1A0VkxjNVJweEJTTXN5WEhZZ20vOE1Qd2lZR2kwYmJx?=
 =?utf-8?B?QU1xQ1VvYjNjbytzWnNhQmdTaHV4TzluQ2prUzNMMmxYMldsTjJNbWVCcGlI?=
 =?utf-8?B?bE9FdDVNQlRmRHdYcEhaRDJPcFNKT0oxSjhVbWc3QzBDakI3M2V4S0dWdmpL?=
 =?utf-8?B?d2NUOTFPaGpKbFJjbVB6aFJrdXhMbTJoU3huTW5XNy9QcWhsTGszQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: UQ/5Qqa1d1ou76f9qYUAwgBZ8r7Dh9Qw+995/kDAeml8Fdh+iSDDHtJ3fesjyjtaJjoCjMMvWHB+bTdZFALMsEMRSe6SZr8+s2dc4tpfjJqhKM+iquvYPMFsqcLLZ/QFg9TGpC46XlQGOiVUe8ElTN1Qe9Dxf7N2Yx5+5jKuciWcE4AHZNlar8lCuEUKxeZP6tCNLQzDTOlvm25P3SQPxiQPdQb+5vAPYk70aHj8IArg1splu0hDUDnXNBiSxytbkFMOKwXDiMZcsAFseRYWs2MMx8XednypxbG/yLDzC9HNA8hgh+tkhdc5VZBHMBNNBmbcuaVldqQRC/k0YJzZHQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c7c358f-a7e2-4c53-544d-08df65820e23
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 08:02:16.6812 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: W41DfLpgeyIJxLWLTLAegDuwM/CxFzKD9ugvuVVqAHd3/4pxW9f5gZ1G3eWIWcw/ii1VKHw7I52CEyory6VEGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6852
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIg
MjQsIDIwMjYgMjo0MyBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMTIvMTldIGRybS9pOTE1L2RwbGw6IEFkZCBhIGhvb2sgdG8g
cXVlcnkgaWYgYSBEUExMDQo+IHN0YXRlIGhhcyBTU0MgZW5hYmxlZA0KPiANCj4gVGhhbmsgeW91
IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRp
YWwgaXNzdWUgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0xvd10gZHJtL2k5MTUvZHBsbDogaW50ZWxf
ZHBsbF9od19zdGF0ZV9zc2NfZW5hYmxlZCgpIGRvYyBjb250cmFkaWN0cw0KPiAgIFdBUk5fT05f
T05DRQ0KPiAtLQ0KPiANCj4gY29tbWl0IGViZjFjMzE3ZTJkMzgzMDZkMWRlM2IwZDJiMmQ2OTY0
YWFmN2RkMjENCj4gQXV0aG9yOiBBcnVuIFIgTXVydGh5IDxhcnVuLnIubXVydGh5QGludGVsLmNv
bT4NCj4gDQo+IGRybS9pOTE1L2RwbGw6IEFkZCBhIGhvb2sgdG8gcXVlcnkgaWYgYSBEUExMIHN0
YXRlIGhhcyBTU0MgZW5hYmxlZA0KPiANCj4gVGhpcyBjb21taXQgYWRkcyBhbiBpc19zc2NfZW5h
YmxlZCgpIERQTEwgbWFuYWdlciBob29rIGZvciB4ZTNwbHBkIERQTExzDQo+IGFuZCBleHBvc2Vz
IGludGVsX2RwbGxfaHdfc3RhdGVfc3NjX2VuYWJsZWQoKSB0byBxdWVyeSB3aGV0aGVyIGEgRFBM
TCBzdGF0ZQ0KPiBoYXMgc3ByZWFkIHNwZWN0cnVtIGNsb2NraW5nIGVuYWJsZWQuDQo+IA0KPiA+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwbGxfbWdy
LmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBsbF9tZ3IuYw0K
PiA+IGluZGV4IGIyOGZhNDc4NWM2MGEuLjkxZGY4OWEzMjEzMjcgMTAwNjQ0DQo+ID4gLS0tIGEv
ZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcGxsX21nci5jDQo+ID4gKysrIGIv
ZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcGxsX21nci5jDQo+IA0KPiBbIC4u
LiBdDQo+IA0KPiA+IEBAIC01MTA3LDYgKzUxMTQsMjYgQEAgdm9pZCBpbnRlbF9kcGxsX3JlbGVh
c2Uoc3RydWN0IGludGVsX2F0b21pY19zdGF0ZQ0KPiAqc3RhdGUsDQo+ID4gIAlkcGxsX21nci0+
cHV0X2RwbGxzKHN0YXRlLCBjcnRjKTsNCj4gPiAgfQ0KPiA+DQo+ID4gKy8qKg0KPiA+ICsgKiBp
bnRlbF9kcGxsX2h3X3N0YXRlX3NzY19lbmFibGVkIC0gY2hlY2sgaWYgYSBEUExMIHN0YXRlIGhh
cyBTU0MNCj4gPiArZW5hYmxlZA0KPiA+ICsgKiBAZGlzcGxheTogaW50ZWxfZGlzcGxheSBkZXZp
Y2UNCj4gPiArICogQGRwbGxfaHdfc3RhdGU6IHRoZSBEUExMIHN0YXRlIHRvIGNoZWNrDQo+ID4g
KyAqDQo+ID4gKyAqIFJldHVybnM6DQo+ID4gKyAqIFRydWUgaWYgdGhlIERQTEwgc3RhdGUgaXMg
Zm9yIGEgRFBMTCB3aXRoIHNwcmVhZCBzcGVjdHJ1bSBjbG9ja2luZw0KPiA+ICtlbmFibGVkLA0K
PiA+ICsgKiBmYWxzZSBvdGhlcndpc2UsIG9yIGlmIHRoaXMgaXNuJ3QgdHJhY2tlZCBmb3IgdGhl
IHBsYXRmb3JtJ3MgRFBMTHMuDQo+ID4gKyAqLw0KPiA+ICtib29sIGludGVsX2RwbGxfaHdfc3Rh
dGVfc3NjX2VuYWJsZWQoc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXksDQo+ID4gKwkJCQkg
ICAgIGNvbnN0IHN0cnVjdCBpbnRlbF9kcGxsX2h3X3N0YXRlDQo+ICpkcGxsX2h3X3N0YXRlKSB7
DQo+ID4gKwljb25zdCBzdHJ1Y3QgaW50ZWxfZHBsbF9tZ3IgKmRwbGxfbWdyID0gZGlzcGxheS0+
ZHBsbC5tZ3I7DQo+ID4gKw0KPiA+ICsJaWYgKGRybV9XQVJOX09OX09OQ0UoZGlzcGxheS0+ZHJt
LCAhZHBsbF9tZ3IgfHwgIWRwbGxfbWdyLQ0KPiA+aXNfc3NjX2VuYWJsZWQpKQ0KPiA+ICsJCXJl
dHVybiBmYWxzZTsNCj4gDQo+IFtTZXZlcml0eTogTG93XQ0KPiBEb2VzIHRoZSBkcm1fV0FSTl9P
Tl9PTkNFKCkgaGVyZSBjb250cmFkaWN0IHRoZSBrZXJuZWwtZG9jIHJldHVybg0KPiBjb250cmFj
dD8NCj4gDQo+IFRoZSBjb21tZW50IGRvY3VtZW50cyByZXR1cm5pbmcgZmFsc2Ugd2hlbiBTU0Mg
aXMgbm90IHRyYWNrZWQgZm9yIHRoZQ0KPiBwbGF0Zm9ybSdzIERQTExzLCBidXQgb25seSB4ZTNw
bHBkX3BsbF9tZ3Igc2V0cyBpc19zc2NfZW5hYmxlZCgpLiAgQW55IGNhbGxlcg0KPiByZWx5aW5n
IG9uIHRoZSBkb2N1bWVudGVkIGJlaGF2aW9yIG9uIG90aGVyIHBsYXRmb3JtcyB3aWxsIHRyaWdn
ZXIgYSB3YXJuaW5nDQo+IHNwbGF0Lg0KPiANCj4gRWl0aGVyIGRyb3AgZHJtX1dBUk5fT05fT05D
RSgpIHNvIHVudHJhY2tlZCBwbGF0Zm9ybXMgcXVpZXRseSByZXR1cm4gZmFsc2UNCj4gKG1hdGNo
aW5nIGludGVsX2RwbGxfdXBkYXRlX3JlZl9jbGtzKCkpLCBvciB1cGRhdGUgdGhlIGtlcm5lbC1k
b2MgdG8gc3RhdGUgdGhhdA0KPiBjYWxsaW5nIHRoaXMgd2l0aG91dCBpc19zc2NfZW5hYmxlZCgp
IGlzIGludmFsaWQuDQo+IA0KSSB3aWxsIGdvIHdpdGggdGhpcyBvcHRpb24NCg0KVGhhbmtzIGFu
ZCBSZWdhcmRzLA0KQXJ1biBSIE11cnRoeQ0KLS0tLS0tLS0tLS0tLS0tLS0tLS0NCg==
