Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9C1606A325
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GtSGpEn4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E24A410E480;
	Wed,  2 Dec 2026 09:02:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29B6810E480;
 Wed,  2 Dec 2026 09:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796202173; x=1827738173;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=V8xXBareuBXC78E7vvb1oTHJRoxV3mb7T+6aJgjbO54=;
 b=GtSGpEn4EO0nKecSpd0cdJEQcIQufuqJZ7AA/3rbRKPuf07zCUNK6dNH
 H0DNyAXfbaRf23D52skXpKrJDOCJi87Ztm1msHhU1VoOzXvUuVp+yBmWR
 MOzDJ66fwOfahcM2KQjga2oXvS8hHAaD8iwRvGJi89tS4QHx6F56UxK1s
 miwtpWJQWx0946EVPntgFVKcor3zl0I5enK35xj6lKGmDCPitDyzffmU5
 apYpOzRjckEUa87jbMmI2ZVRdHsWPCFxqEjKz8a/Ya2xNHbHiaNhYXrCU
 dJ3ffz1IxAzIOnVWn5Lr2S4ypOY7YLImzVkVfks9itzUdFqx19nvfhVB6 Q==;
X-CSE-ConnectionGUID: fLHzoHyPSAyKizNrvmwVRA==
X-CSE-MsgGUID: BWB9cv37QzK2Y/JP8YUMaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5082795"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5082795"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:02:51 -0800
X-CSE-ConnectionGUID: ARa3vd0sRp+adK+kTbvJjQ==
X-CSE-MsgGUID: ijo6J2+TTIOSgjnwUfC1YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13283558"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:02:50 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:02:50 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 01:02:50 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.43)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:02:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lntMfVwoVA6oV3wr0VokwSDffiV+P7hZ7QjDziV4RQGlHVtQ9aWT5/Fo56rurbkO3JFlG3DXX2XtrJI9Y8iD8Xkt37KPkp5WNbqos8vTzPUm22Uk4zQAnlDlbtPzmg1GsvnAQ+9n+gmlsMRxwHVJp3TmTOC6HKRCRSSOPraGZLIdV7ZQqiaFGzSLjDHZOgvn8vMP1rFxzE6IgmZrZemloeGgWz5Z+8mUH5TZRU28LEGcp70wTLOchnFeIW/O1RdxfFD64ji2nIjCgdlsGASs/EQxBQEKdUMZg1FkgFYFop36BDfnap7klMo65+jr5rVkmYmkrjpyPXto17M+razXIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V8xXBareuBXC78E7vvb1oTHJRoxV3mb7T+6aJgjbO54=;
 b=GHHyKGIXepqiN5JmMujxT8G4nlMlJzdvlerl32W+N0fRRNhm2FGh+k5GthbhIUA1xO0uzOXvGkxcHrUjjCGB9KZyxDViYvtsdzTKQ92N3SwEQ6mF+/cJXYqReBGuUXvCwoIQIRiOVKJ2drPdRHhv/Cvdhd7faB6EmuQbK5pf2Q6X2scDak8fkeX+NHow6mBVHiWqtpjEOAtex7iFa+RFfVqlVsg9CySoXTBMpXNI8G/46E536I0QEBJl2X8O8yAWfOLMSN0z4GGDOFFxHkMBwW/5Gk0Rj0N6qCqBnZFShZdAeF9IJYiZxWUPhbVtrBI+8n1PT5pKUzitFV9iuf1HAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 IA3PR11MB9086.namprd11.prod.outlook.com (2603:10b6:208:57b::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 2 Dec 2026 09:02:41 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:02:41 +0000
Message-ID: <0b12198d-ab02-42b1-8c19-c12457c19131@intel.com>
Date: Wed, 2 Dec 2026 14:32:31 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 2/3] drm/ras: Add retired-pages node type
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <dri-devel@lists.freedesktop.org>, 
 Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, Jakub Kicinski <kuba@kernel.org>, "Raag
 Jadav" <raag.jadav@intel.com>, Zack McKevitt
 <zachary.mckevitt@oss.qualcomm.com>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>
References: <cover.1796060999.git.rodrigo.vivi@intel.com>
 <dfa9baca79a59238e261ffa8657a01e55a38073e.1796060999.git.rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <dfa9baca79a59238e261ffa8657a01e55a38073e.1796060999.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0046.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:81::16) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|IA3PR11MB9086:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e8b0710-36cc-4e26-a4bc-08df50530547
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|10067099003|56012099006|261022075727099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261102130727099003|11063799006|261009223027099003|261009220027099003|261009223327099003|261009221727099003|261009221227099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: q9Cx4iIJKV/DDAJpq1a/FjC4C7cgLT/nc3ZTKbgGNol5f777nBTElBYIb1BUKE8OaYECaQhLZWqeOvHmru8OcBkpUlUQ0TADzrOR0FYT3XXVSHNv9DBP224sv0OjgN2ftYBXrg0K74sGduFxHlY2yYu5l2CCSRLQiNcBJdzC2dEOBNRkq25yJ95GJWirbYytuSNlquBRglHcpw9zn4rYEXyQoLVNuaGWF3PlC/vq8vyJzHgCdE+A4ieK2xguf75riKgtMRAiqYFB8UbHJSFZJdr/dA1Ze48nSy1WYV6i1gLV/dcXJTu2jzdWVC9/Ob9qHMtzDb3IRarphG5TpTlUJcyG2LAGbPH4lWTg84BeAf2VQWedTd6hwuIKbAN8YNVQvX/9LB3/DpOhae/yURS9wSdJ7MhqOVGdV+EQhINx6EN3/g4fkm9VPVJI/F4RytV+bjrM0rPwqd0RzzzEyTzwBUf5ygltS+qzqmFTn/weH7SFgcbsR6e+NlcTbHsWrYOlT5K1dnr6XijK8JFl0CrH3bvCIXRfYP6iXilw2H6zXoYO4xIoBL1YxLTiIPAdlMQoOtVpTLKrfZOpC/L3IYRcMWqzpPNBwpC1gEfa6qi3LY+wu171DkZVbHB3pJE5nIlTleDxZYrTszdsjdoQCv+GtVkZUwmNIfe9MabX7sRdQ/8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261102130727099003)(11063799006)(261009223027099003)(261009220027099003)(261009223327099003)(261009221727099003)(261009221227099003)(22082099003)(18002099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cDhqZWsxK00zWXdIRkhHak5IZ05nQVBOZnZvM2d2dmRycHF5UUQ2QlJKdlYw?=
 =?utf-8?B?MXYzRUlQM0VhditvcUo2ZTVvNWU4MGlCcDBWblhmRkxaOHhidUMwY0paaEM2?=
 =?utf-8?B?a3NNN3gxSktpYVNJWENFM0ZNdmQ0VHczaTJjNzV2eEN3UmE5YUcxb2FPVk1m?=
 =?utf-8?B?R0gwWTFobDRWVUViRFBsK3JmbXVoVFRmc093M3FsbC9Xb1VtTEpTcWRuS3VF?=
 =?utf-8?B?NngvM0oremFUcndERTFYeGpEMmJVbXJQQkdzZkRRcERXbXh6Ri9ISy8xQ1RO?=
 =?utf-8?B?QjNscjJtVXcvb2gva2dOaTR4c2l6VzhwbGVkVjM1VjF3NFI2dHJzbmRmck9n?=
 =?utf-8?B?V1hrcXhkMkxCc0N5dzgzdG5DaytBM05CSHBaV25FYi9HQnE2MksvVTZwVVRp?=
 =?utf-8?B?MlZKMDJSaHRqRzJXYlJFdXBpcnJJZEZTaHorQWd5cVdUb21jNDVxeG5ZRVpm?=
 =?utf-8?B?Nkg3NHhnTm00bzFFVHV0djZVRHorWEhONnZGdFZ0UG05RVM0eTZIdzFKYU5O?=
 =?utf-8?B?OXFqTUhWeGRRdjhyUW1FVFIwbWtXYysrTmFhaVQwYlVTRGJjZjJOZVlMVm5r?=
 =?utf-8?B?eHhPS1hlWGRVUlNMcXdWT0Y2Z1RYQklVNnFyQzlJNXF5cWxOWHF6Uk1rUTFI?=
 =?utf-8?B?RC9aWURGS3VCeS91YnFVM1kxQzJHUDhNcHp4QndTa0ZaV09rcEEvcjAxU1Fa?=
 =?utf-8?B?OFlySVFReFdXRkwvZTNkUTF1YUR1YXJPU2w0R1dHeXkvTU5PcWh5bFlGQnFt?=
 =?utf-8?B?VEhBN1I5b2hhVVVWZ1hIUXFhbnI2SkptQTF2ekVwbDBlWEhlVTRGdHI0U1Vm?=
 =?utf-8?B?QWh2SERxdFZhOEZtcDlaUStheEdrTVFiVDRVb2laVGZTTDlHaDU3cnhPTG5h?=
 =?utf-8?B?N3pwakNIYlFSWUg5QS9TQ3RKMkd1alNJeVg5SlpXMVc3aHVzRkF0M1dhdFRh?=
 =?utf-8?B?Vmx2K3pMSlgzV0ZmNlJjRjhzczB3bU9zZ0ZVd0xRUTAzZTVmR21yTzZYR0Vj?=
 =?utf-8?B?SUJUYzdqMmZZUnh2V1VxN004dVVKYUc4Tmpnb215ZHN5Mk1uUlpIVDNzWUJh?=
 =?utf-8?B?STIrcGovMGJSN2kwclJuQXd6VlRVU2pHeUZEWWRDTHZuSTVIWldkeFFWUkJ1?=
 =?utf-8?B?dDI3N1IwbnBoTG9VcFN4WmtsYzVLNnNBQmF6L0pJY2ZWRk00cEFLQlhVSFlm?=
 =?utf-8?B?eWxmdVl4aXZqK1VCRUpQUjNUYzMyd1pxa1dFZzU2YkxIL0N4bFRRUk5yTnFn?=
 =?utf-8?B?SHNCd1BFdGc0ajBIMm5MQ2RLNDUwbGcxOGRaYmdsenkwTWEyakhSbTc5OXhI?=
 =?utf-8?B?Nm1pZzNtdFVqKzN1SzFpYXBLajU0UUU1MzdqZ2E2c1J2Z3p4VGV6a0NuNUxy?=
 =?utf-8?B?WkhaWnJmMFlybksvTFJZRFVOUnR2N1U2YkE3U1V6cXdNSERqaUZjZ0dRc0xF?=
 =?utf-8?B?UjVnR0o3eTREZEhoMzY3Smg4ZWZ6Y3U2c0N3RGRydXBrYTRLVk5oVUZadTU1?=
 =?utf-8?B?VWx3WHg4cFYxZHJpSDZEdm0wdFR1N2Q1ZjNrT3lYY0VkTmFHVG16V1hOREZw?=
 =?utf-8?B?ekZIU3AvYkpPMzNqakJycTZjNndHdzFoTWZoMXpVNEJGYjNpZkFVL0h4UWty?=
 =?utf-8?B?S0o4SzRlUnkrLys1b2lNaFMyaXdDYW9IQ1czbklLWTM5NnVIVVFkL1ptT0Jx?=
 =?utf-8?B?UkFoTXNxNGYwRXFFeHI1VVJwS2h0czh5S0YwWTRBcUhOTXhUWDR4VENnZkpJ?=
 =?utf-8?B?Q0hkMy9XWG9JT3pOaVEwSGUrVzdyVXR4NXgwN2RFaHdTVWtjQ1ZWaXdtN2JB?=
 =?utf-8?B?OFdQemNBMjdndzdWYW1JNXV3RmRnUkVNT1Nsc2xtWVBjdEFZS1BMZEduNkVm?=
 =?utf-8?B?ZHBzUWpxSENqbld6YWtCUzdxbVZ1OEhYMnpUL3BBbW5lMXY4M1BaYVRoM25t?=
 =?utf-8?B?V3RxbGZESVI5YXRYL21HdG81SlkrTVkva3VOcXRCamVaWEF6R2IyMU9lVDRs?=
 =?utf-8?B?UmxteGI0OHhOK1J4b0dRK3RQdnc1bHVVczVLdW5xZkhMRFpmV2hrbUdYc0Qz?=
 =?utf-8?B?UklubzkyU1lMZTdsb0Z5U3BWSUtuVHhHVVhORHk4TzBET2YrVmtaK3U5amph?=
 =?utf-8?B?eTJONS9sWDIvSTd1WE1CN1ZWbzJwK0lLdHBLZHhUOGczWEorMU9CeHZPTDhp?=
 =?utf-8?B?VXFiM3IrYnZYNDYraW9oTzdWbVFkTEpNaE5ESjZrMGJDeWdNQlNxSk01RkJW?=
 =?utf-8?B?dUVUVHlqTUlDbUpiSmFiNG9qTm5zcmptYjA3d3RJY0VSNDVHSlpQM08xOHRj?=
 =?utf-8?B?WkRPOW52QkhGR1AxaXUwRWtzYmdmYUNNMjlKODg2VW5iOE5IRTBXZz09?=
X-Exchange-RoutingPolicyChecked: bn2BHGggXgqP0skl/mn+xT01f5vdeiUYlusyYZumMGLyj1D+4jvQdHKYVY0R24ps3/VTiU2JLWN834lf9gUNj0JaSNqXsSB/wZFuQjtq3P5NQ6etABd/6+7586qf+2murih++Bc4sbImMj5IX/Eqzczp/ZOTjXnq8oUGRskhQ2taJs84qJo9Bgv5bj7wqgzImQsqXXqIZiY+qcNAfInGzWjk+oz3+ywuMIqb6GsH2YOiB2/lldPMjjoxgyO/qxH0gMWKUihbHlW2iIOZkcBsrgOgsHEv/gP7pR5FqWRB4tzdRNQhPUJ0sOXXPylLKoPkjnJSmVfETVsOkI9oR6gEuQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e8b0710-36cc-4e26-a4bc-08df50530547
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:02:41.4564 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xWm/BLhvttYhzjcVhqGlzJ9QDBDxLs2RDGl4kebeEc13Zf6Ls3ki7tneTkbYUFvo2r13sVv45qC6WMUan7bUpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9086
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30-11-2026 23:23, Rodrigo Vivi wrote:
> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>
> Add a retired-pages node type to drm-ras so drivers can report the
> memory pages they have taken out of service, with two operations:
>
>   - get-retired-pages: dump one entry per page with its address, size
>     and status (retired, pending or failed). The list is read once, when
>     the dump starts.
>   - get-retired-pages-info: return the maximum number of pages that can
>     be retired.
>
> v3 (Rodrigo+LLM):
>   - Split the drm-ras core from the xe user.
>   - Flatten the page attributes and name the node type retired-pages
>     instead of retired-resources, avoiding the over-wrapping
>     anti-pattern pointed out by Jakub: the type-specific nest and the
>     resource-type enum are gone.
>   - Use uint for address, size and max-pages, no pad (Jakub).
>   - Start the status enum at 1.
>   - Move max-pages to its own do operation instead of a leading dump
>     entry.
>   - Set NLM_F_DUMP_INTR from a driver generation counter.
>   - Report unknown node IDs with NL_SET_BAD_ATTR.
>   - Removed deprecated Assisted-by tag.
>
> v4 (Rodrigo+LLM):
>   - Check the dump consistency once a page message is filled (Sashiko),
>     and on the final NLMSG_DONE (local Sashiko), so NLM_F_DUMP_INTR is
>     not lost.
>   - Make the error-counter operations reject other node types (Sashiko).
>   - Hold a node reference in the new handlers (local Sashiko).
>   - Rebase on the telemetry node type, moving the type check of its
>     handlers into drm_ras_node_get().
>
> v5 (Rodrigo+LLM):
>   - Split the node and callback checks in the clear-error-counter doit,
>     and write the new handlers like the error-counter ones, with
>     put_node labels and an inline dump loop, for consistency (Riana).
>   - Drop node-id from the dump entries (Riana).
>
> v6 (Rodrigo+LLM):
>   - Take a snapshot of the retired pages when the dump starts, instead of
>     asking the driver for each page, so large lists are dumped in linear
>     time. The snapshot is consistent, so NLM_F_DUMP_INTR and the
>     generation counter are gone (Riana).
>   - Move the type check of drm_ras_node_get() to its own patch (Riana).
>   - Let drm-ras own the snapshot array, which drivers fill with
>     drm_ras_retired_pages_add(), and do not sort it (Riana).
>   - Pass the info to the driver in a struct, so it can grow, and drop
>     node-id from the get-retired-pages-info reply (Riana).
>   - Document each retired-page-status value, which also documents them
>     in the uAPI header, and reword the max-pages and info docs (Riana).
>   - Name the dump hooks pre/post like the other drm-ras ones, and use
>     struct nlattr for the message headers (Riana).
>
> v7 (Rodrigo+LLM):
>   - Move the clear-error-counter split to the node type patch (Riana).

There is documentation missing in drm-ras.rst. If there is a new rev can we
add that too.

>
> Cc: Jakub Kicinski <kuba@kernel.org>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
> Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
> Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   Documentation/netlink/specs/drm_ras.yaml |  78 +++++++-
>   drivers/gpu/drm/drm_ras.c                | 240 ++++++++++++++++++++++-
>   drivers/gpu/drm/drm_ras_nl.c             |  26 +++
>   drivers/gpu/drm/drm_ras_nl.h             |   6 +
>   include/drm/drm_ras.h                    |  68 +++++++
>   include/uapi/drm/drm_ras.h               |  34 +++-
>   6 files changed, 446 insertions(+), 6 deletions(-)
>
> diff --git a/Documentation/netlink/specs/drm_ras.yaml b/Documentation/netlink/specs/drm_ras.yaml
> index 0f1ceb705d3d..7cab42685568 100644
> --- a/Documentation/netlink/specs/drm_ras.yaml
> +++ b/Documentation/netlink/specs/drm_ras.yaml
> @@ -16,16 +16,33 @@ definitions:
>       type: enum
>       name: node-type
>       value-start: 1
> -    entries: [error-counter, telemetry]
> +    entries: [error-counter, telemetry, retired-pages]
>       doc: >-
>            Type of the node. The error-counter nodes expose reliability counters
> -         for a hardware/software component, and telemetry nodes expose an
> -         interface for reading and writing telemetry values to a device.
> +         for a hardware/software component, telemetry nodes expose an
> +         interface for reading and writing telemetry values to a device, and
> +         retired-pages nodes list the memory pages that have been taken out
> +         of service.
>     -
>       type: flags
>       name: telemetry-field-mode
>       entries: [read, write]
>       doc: Bitmask of access modes supported by a telemetry field.
> +  -
> +    type: enum
> +    name: retired-page-status
> +    value-start: 1
> +    doc: Status of a retired page.
> +    entries:
> +      -
> +        name: retired
> +        doc: The page is reserved and out of service.
> +      -
> +        name: pending
> +        doc: The retirement is queued, but the reservation is not complete yet.
> +      -
> +        name: failed
> +        doc: The reservation failed, and the page may still be in use.
>   
>   attribute-sets:
>     -
> @@ -140,6 +157,30 @@ attribute-sets:
>           doc: >-
>                Bitmask of access modes (read/write) supported by the
>                telemetry field.
> +  -
> +    name: retired-page-attrs
> +    attributes:
> +      -
> +        name: node-id
> +        type: u32
> +        doc: Node ID targeted by this retired pages operation.
> +      -
> +        name: address
> +        type: uint
> +        doc: Device address of the retired page.

Sorry.. I missed this in previous revision.
I was testing this today and saw addresses as decimal.

Addresses are conventionally shown in hex in the kernel, matching dmesg 
conventions.
Can we change the type to u64 and add display-hint: hex accordingly?

ynl tool doesn't consider the display-hint for uint.

          name: address
-        type: uint
+        type: u64
          doc: Device address of the retired page.
+        display-hint: hex


$ sudo ynl --family drm_ras --dump get-retired-pages --json '{"node-id":2}'
[{'address': '0x512000', 'size': 4096, 'status': 'retired'},
  {'address': '0x510000', 'size': 4096, 'status': 'retired'},,
  {'address': '0x511000', 'size': 4096, 'status': 'retired'},
  {'address': '0x513000', 'size': 4096, 'status': 'retired'}]

Thanks
Riana

> +      -
> +        name: size
> +        type: uint
> +        doc: Size of the retired page in bytes.
> +      -
> +        name: status
> +        type: u32
> +        doc: Retirement status of the page.
> +        enum: retired-page-status
> +      -
> +        name: max-pages
> +        type: uint
> +        doc: Maximum number of pages that can be retired.
>   
>   operations:
>     list:
> @@ -287,6 +328,37 @@ operations:
>               - field
>               - field-name
>               - mode
> +    -
> +      name: get-retired-pages
> +      doc: >-
> +           Retrieve the pages retired on a retired-pages node, one entry per
> +           page. The list is read once, when the dump starts.
> +      attribute-set: retired-page-attrs
> +      flags: [admin-perm]
> +      dump:
> +        pre: drm-ras-nl-pre-retired-pages
> +        post: drm-ras-nl-post-retired-pages
> +        request:
> +          attributes:
> +            - node-id
> +        reply:
> +          attributes:
> +            - address
> +            - size
> +            - status
> +    -
> +      name: get-retired-pages-info
> +      doc: >-
> +           Retrieve the retired pages info of a retired-pages node.
> +      attribute-set: retired-page-attrs
> +      flags: [admin-perm]
> +      do:
> +        request:
> +          attributes:
> +            - node-id
> +        reply:
> +          attributes:
> +            - max-pages
>   
>   mcast-groups:
>     list:
> diff --git a/drivers/gpu/drm/drm_ras.c b/drivers/gpu/drm/drm_ras.c
> index c9707d69611d..618b6a44c95b 100644
> --- a/drivers/gpu/drm/drm_ras.c
> +++ b/drivers/gpu/drm/drm_ras.c
> @@ -69,6 +69,14 @@
>    *     Each field contains the uAPI defined enum string, its numerical value,
>    *     and its mode bitmask, which encodes read/write capabilities.
>    *
> + * 11. GET_RETIRED_PAGES: Dump the retired pages of a given node.
> + *     Userspace must provide Node ID.
> + *     Returns one entry per page with its address, size and status.
> + *
> + * 12. GET_RETIRED_PAGES_INFO: Get the retired pages info of a given node.
> + *     Userspace must provide Node ID.
> + *     Returns the maximum number of pages that can be retired.
> + *
>    * Node registration:
>    *
>    * - drm_ras_node_register(): Registers a new node and assigns
> @@ -121,6 +129,13 @@
>    *     + The driver can optionally provide a pre_doit callback, telemetry_pre(),
>    *       to enforce permissions checks on telemetry operations.
>    *
> + * - RETIRED_PAGES:
> + *     + The driver must implement the query_retired_pages() callback, adding
> + *       each retired page of the node to the snapshot of the dump with
> + *       drm_ras_retired_pages_add().
> + *     + The driver can implement query_retired_pages_info() to report the
> + *       maximum number of pages that can be retired.
> + *
>    * Netlink handlers:
>    *
>    * - drm_ras_nl_list_nodes_dumpit(): Implements the LIST_NODES
> @@ -147,10 +162,26 @@
>    * - drm_ras_nl_telemetry_list_fields_dumpit(): Implements the TELEMETRY_LIST_FIELDS
>    *   dumpit operation, enumerating all telemetry fields and their supported
>    *   access modes for a telemetry node.
> + * - drm_ras_nl_pre_retired_pages(): GET_RETIRED_PAGES dump start operation,
> + *   taking a snapshot of the retired pages of a specific node.
> + * - drm_ras_nl_get_retired_pages_dumpit(): Implements the GET_RETIRED_PAGES dumpit
> + *   operation, listing the retired pages of the snapshot.
> + * - drm_ras_nl_post_retired_pages(): GET_RETIRED_PAGES dump done operation,
> + *   freeing the snapshot.
> + * - drm_ras_nl_get_retired_pages_info_doit(): Implements the GET_RETIRED_PAGES_INFO
> + *   doit operation, fetching the retired pages info of a specific node.
>    */
>   
>   static DEFINE_XARRAY_ALLOC(drm_ras_xa);
>   
> +/* State of a GET_RETIRED_PAGES dump */
> +struct drm_ras_retired_pages_ctx {
> +	/* Snapshot of the retired pages, taken when the dump starts */
> +	struct drm_ras_retired_pages snapshot;
> +	/* Index of the next page of @snapshot to dump */
> +	u32 next;
> +};
> +
>   /*
>    * Per-command netlink context. Overlaid on the callback storage (cb->ctx) for
>    * dumps and on genl_info (info->ctx) for doits. @node pins the node targeted by
> @@ -162,6 +193,8 @@ struct drm_ras_ctx {
>   	unsigned long restart;
>   	/* Node targeted by a telemetry get/set doit */
>   	struct drm_ras_node *node;
> +	/* State of a retired pages dump */
> +	struct drm_ras_retired_pages_ctx retired;
>   };
>   
>   static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
> @@ -789,6 +822,208 @@ int drm_ras_nl_set_error_threshold_doit(struct sk_buff *skb, struct genl_info *i
>   	return ret;
>   }
>   
> +static struct drm_ras_node *get_retired_pages_node(const struct genl_info *info)
> +{
> +	struct nlattr *attr = info->attrs[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID];
> +	struct drm_ras_node *node;
> +
> +	node = drm_ras_node_get(nla_get_u32(attr), DRM_RAS_NODE_TYPE_RETIRED_PAGES);
> +	if (!node)
> +		NL_SET_BAD_ATTR(info->extack, attr);
> +
> +	return node;
> +}
> +
> +static int msg_put_retired_page(struct sk_buff *msg,
> +				const struct drm_ras_retired_page *page)
> +{
> +	int ret;
> +
> +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS, page->address);
> +	if (ret)
> +		return ret;
> +
> +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE, page->size);
> +	if (ret)
> +		return ret;
> +
> +	return nla_put_u32(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS, page->status);
> +}
> +
> +/**
> + * drm_ras_retired_pages_add() - Add a page to a retired pages snapshot
> + * @list: Snapshot passed to the query_retired_pages() callback
> + * @page: Retired page to add
> + *
> + * Return: 0 on success, or -ENOMEM if @list cannot grow.
> + */
> +int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> +			      const struct drm_ras_retired_page *page)
> +{
> +	struct drm_ras_retired_page *pages;
> +	u32 capacity;
> +
> +	if (list->count == list->capacity) {
> +		capacity = max(16U, 2 * list->capacity);
> +		pages = kvrealloc(list->pages, array_size(capacity, sizeof(*pages)), GFP_KERNEL);
> +		if (!pages)
> +			return -ENOMEM;
> +
> +		list->pages = pages;
> +		list->capacity = capacity;
> +	}
> +
> +	list->pages[list->count++] = *page;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL(drm_ras_retired_pages_add);
> +
> +/**
> + * drm_ras_nl_pre_retired_pages() - Take a snapshot of the retired pages
> + * @cb: Callback context for multi-part dumps
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb)
> +{
> +	const struct genl_info *info = genl_info_dump(cb);
> +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> +	struct drm_ras_node *node;
> +	int ret;
> +
> +	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
> +		return -EINVAL;
> +
> +	node = get_retired_pages_node(info);
> +	if (!node)
> +		return -ENOENT;
> +
> +	ret = node->query_retired_pages(node, &ctx->retired.snapshot);
> +	drm_ras_node_put(node);
> +	if (ret)
> +		kvfree(ctx->retired.snapshot.pages);
> +
> +	return ret;
> +}
> +
> +/**
> + * drm_ras_nl_get_retired_pages_dumpit() - Dump the retired pages of a node
> + * @skb: Netlink message buffer
> + * @cb: Callback context for multi-part dumps
> + *
> + * Appends one message per retired page of the snapshot. The dump resumes from
> + * the next page after a buffer overflow.
> + *
> + * Return: 0 if all pages fit in @skb, -EMSGSIZE if the buffer filled up
> + *         (requires multi-part continuation), or a negative error code on
> + *         failure.
> + */
> +int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
> +					struct netlink_callback *cb)
> +{
> +	const struct genl_info *info = genl_info_dump(cb);
> +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> +	struct nlattr *hdr;
> +	int ret = 0;
> +
> +	for (; ctx->retired.next < ctx->retired.snapshot.count; ctx->retired.next++) {
> +		hdr = genlmsg_iput(skb, info);
> +		if (!hdr) {
> +			ret = -EMSGSIZE;
> +			break;
> +		}
> +
> +		ret = msg_put_retired_page(skb, &ctx->retired.snapshot.pages[ctx->retired.next]);
> +		if (ret) {
> +			genlmsg_cancel(skb, hdr);
> +			break;
> +		}
> +
> +		genlmsg_end(skb, hdr);
> +	}
> +
> +	return ret;
> +}
> +
> +/**
> + * drm_ras_nl_post_retired_pages() - Free the retired pages snapshot
> + * @cb: Callback context for multi-part dumps
> + *
> + * Return: 0.
> + */
> +int drm_ras_nl_post_retired_pages(struct netlink_callback *cb)
> +{
> +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> +
> +	kvfree(ctx->retired.snapshot.pages);
> +
> +	return 0;
> +}
> +
> +/**
> + * drm_ras_nl_get_retired_pages_info_doit() - Query the retired pages info of a node
> + * @skb: Netlink message buffer
> + * @info: Generic Netlink info containing attributes of the request
> + *
> + * Return: 0 on success, or negative errno on failure.
> + */
> +int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
> +					   struct genl_info *info)
> +{
> +	struct drm_ras_retired_pages_info pages_info = {};
> +	struct drm_ras_node *node;
> +	struct sk_buff *msg;
> +	struct nlattr *hdr;
> +	int ret;
> +
> +	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
> +		return -EINVAL;
> +
> +	node = get_retired_pages_node(info);
> +	if (!node)
> +		return -ENOENT;
> +
> +	if (!node->query_retired_pages_info) {
> +		ret = -EOPNOTSUPP;
> +		goto put_node;
> +	}
> +
> +	ret = node->query_retired_pages_info(node, &pages_info);
> +	if (ret)
> +		goto put_node;
> +
> +	msg = genlmsg_new(NLMSG_GOODSIZE, GFP_KERNEL);
> +	if (!msg) {
> +		ret = -ENOMEM;
> +		goto put_node;
> +	}
> +
> +	hdr = genlmsg_iput(msg, info);
> +	if (!hdr) {
> +		ret = -EMSGSIZE;
> +		goto free_msg;
> +	}
> +
> +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES, pages_info.max_pages);
> +	if (ret)
> +		goto cancel_msg;
> +
> +	genlmsg_end(msg, hdr);
> +
> +	drm_ras_node_put(node);
> +
> +	return genlmsg_reply(msg, info);
> +
> +cancel_msg:
> +	genlmsg_cancel(msg, hdr);
> +free_msg:
> +	nlmsg_free(msg);
> +put_node:
> +	drm_ras_node_put(node);
> +	return ret;
> +}
> +
>   /**
>    * drm_ras_nl_pre_telemetry - Look up the telemetry node and enforce permissions
>    * @ops: Generic netlink operations
> @@ -1106,7 +1341,6 @@ int drm_ras_node_register(struct drm_ras_node *node)
>   	if (!node->device_name || !node->node_name)
>   		return -EINVAL;
>   
> -	/* Currently, only Error Counter and Telemetry endpoints are supported */
>   	switch (node->type) {
>   	case DRM_RAS_NODE_TYPE_ERROR_COUNTER:
>   		/* Mandatory entries for Error Counter Node */
> @@ -1118,6 +1352,10 @@ int drm_ras_node_register(struct drm_ras_node *node)
>   		if (!node->telemetry_get || !node->telemetry_fields)
>   			return -EINVAL;
>   		break;
> +	case DRM_RAS_NODE_TYPE_RETIRED_PAGES:
> +		if (!node->query_retired_pages)
> +			return -EINVAL;
> +		break;
>   	default:
>   		return -EINVAL;
>   	}
> diff --git a/drivers/gpu/drm/drm_ras_nl.c b/drivers/gpu/drm/drm_ras_nl.c
> index 589c6445eff7..3fadd8742760 100644
> --- a/drivers/gpu/drm/drm_ras_nl.c
> +++ b/drivers/gpu/drm/drm_ras_nl.c
> @@ -59,6 +59,16 @@ static const struct nla_policy drm_ras_telemetry_list_fields_nl_policy[DRM_RAS_A
>   	[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID] = { .type = NLA_U32, },
>   };
>   
> +/* DRM_RAS_CMD_GET_RETIRED_PAGES - dump */
> +static const struct nla_policy drm_ras_get_retired_pages_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
> +	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
> +};
> +
> +/* DRM_RAS_CMD_GET_RETIRED_PAGES_INFO - do */
> +static const struct nla_policy drm_ras_get_retired_pages_info_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
> +	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
> +};
> +
>   /* Ops table for drm_ras */
>   static const struct genl_split_ops drm_ras_nl_ops[] = {
>   	{
> @@ -126,6 +136,22 @@ static const struct genl_split_ops drm_ras_nl_ops[] = {
>   		.maxattr	= DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID,
>   		.flags		= GENL_CMD_CAP_DUMP,
>   	},
> +	{
> +		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES,
> +		.start		= drm_ras_nl_pre_retired_pages,
> +		.dumpit		= drm_ras_nl_get_retired_pages_dumpit,
> +		.done		= drm_ras_nl_post_retired_pages,
> +		.policy		= drm_ras_get_retired_pages_nl_policy,
> +		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
> +		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DUMP,
> +	},
> +	{
> +		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
> +		.doit		= drm_ras_nl_get_retired_pages_info_doit,
> +		.policy		= drm_ras_get_retired_pages_info_nl_policy,
> +		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
> +		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
> +	},
>   };
>   
>   static const struct genl_multicast_group drm_ras_nl_mcgrps[] = {
> diff --git a/drivers/gpu/drm/drm_ras_nl.h b/drivers/gpu/drm/drm_ras_nl.h
> index 7a1cba70fd50..9d6c43279eb1 100644
> --- a/drivers/gpu/drm/drm_ras_nl.h
> +++ b/drivers/gpu/drm/drm_ras_nl.h
> @@ -17,6 +17,8 @@ int drm_ras_nl_pre_telemetry(const struct genl_split_ops *ops,
>   void
>   drm_ras_nl_post_telemetry(const struct genl_split_ops *ops,
>   			  struct sk_buff *skb, struct genl_info *info);
> +int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb);
> +int drm_ras_nl_post_retired_pages(struct netlink_callback *cb);
>   
>   int drm_ras_nl_list_nodes_dumpit(struct sk_buff *skb,
>   				 struct netlink_callback *cb);
> @@ -34,6 +36,10 @@ int drm_ras_nl_telemetry_get_doit(struct sk_buff *skb, struct genl_info *info);
>   int drm_ras_nl_telemetry_set_doit(struct sk_buff *skb, struct genl_info *info);
>   int drm_ras_nl_telemetry_list_fields_dumpit(struct sk_buff *skb,
>   					    struct netlink_callback *cb);
> +int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
> +					struct netlink_callback *cb);
> +int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
> +					   struct genl_info *info);
>   
>   enum {
>   	DRM_RAS_NLGRP_ERROR_REPORT,
> diff --git a/include/drm/drm_ras.h b/include/drm/drm_ras.h
> index 76bdcc6f96a5..26bc9006f0d7 100644
> --- a/include/drm/drm_ras.h
> +++ b/include/drm/drm_ras.h
> @@ -28,6 +28,41 @@ struct drm_ras_telemetry_field {
>   	u32 mode;
>   };
>   
> +/**
> + * struct drm_ras_retired_page - A retired page reported by a driver
> + */
> +struct drm_ras_retired_page {
> +	/** @address: Device address of the page. */
> +	u64 address;
> +	/** @size: Size of the page in bytes. */
> +	u64 size;
> +	/** @status: Retirement status (enum drm_ras_retired_page_status). */
> +	enum drm_ras_retired_page_status status;
> +};
> +
> +/**
> + * struct drm_ras_retired_pages - A snapshot of the retired pages of a node
> + *
> + * Owned by drm-ras. Drivers only add pages to it with
> + * drm_ras_retired_pages_add().
> + */
> +struct drm_ras_retired_pages {
> +	/** @pages: Array of the retired pages. */
> +	struct drm_ras_retired_page *pages;
> +	/** @count: Number of pages in @pages. */
> +	u32 count;
> +	/** @capacity: Number of pages @pages can hold. */
> +	u32 capacity;
> +};
> +
> +/**
> + * struct drm_ras_retired_pages_info - Retired pages info of a node
> + */
> +struct drm_ras_retired_pages_info {
> +	/** @max_pages: Maximum number of pages that can be retired. */
> +	u64 max_pages;
> +};
> +
>   /**
>    * struct drm_ras_node - A DRM RAS Node
>    */
> @@ -184,6 +219,34 @@ struct drm_ras_node {
>   	int (*telemetry_set)(struct drm_ras_node *ep, u64 *field, s64 *value,
>   			     s64 *status);
>   
> +	/* Retired-Pages Related Callbacks */
> +
> +	/**
> +	 * @query_retired_pages:
> +	 *
> +	 * This callback is used by drm-ras to take a snapshot of the retired
> +	 * pages of a node. It must add each retired page of the node to @list
> +	 * with drm_ras_retired_pages_add().
> +	 *
> +	 * The @query_retired_pages is a mandatory callback for
> +	 * retired_pages_node.
> +	 *
> +	 * Returns: 0 on success, negative error code on failure.
> +	 */
> +	int (*query_retired_pages)(struct drm_ras_node *node,
> +				   struct drm_ras_retired_pages *list);
> +
> +	/**
> +	 * @query_retired_pages_info:
> +	 *
> +	 * This callback is used by drm-ras to query the retired pages info of a
> +	 * node.
> +	 *
> +	 * Returns: 0 on success, negative error code on failure.
> +	 */
> +	int (*query_retired_pages_info)(struct drm_ras_node *node,
> +					struct drm_ras_retired_pages_info *info);
> +
>   	/** @priv: Driver private data */
>   	void *priv;
>   
> @@ -209,12 +272,17 @@ int drm_ras_node_register(struct drm_ras_node *node);
>   void drm_ras_node_unregister(struct drm_ras_node *node);
>   int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id, const char *error_name,
>   			   u32 value);
> +int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> +			      const struct drm_ras_retired_page *page);
>   #else
>   static inline int drm_ras_node_register(struct drm_ras_node *node) { return 0; }
>   static inline void drm_ras_node_unregister(struct drm_ras_node *node) { }
>   static inline int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id,
>   					 const char *error_name, u32 value)
>   { return 0; }
> +static inline int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> +					    const struct drm_ras_retired_page *page)
> +{ return 0; }
>   #endif
>   
>   #endif
> diff --git a/include/uapi/drm/drm_ras.h b/include/uapi/drm/drm_ras.h
> index 56e0588af5d5..834741da2459 100644
> --- a/include/uapi/drm/drm_ras.h
> +++ b/include/uapi/drm/drm_ras.h
> @@ -12,12 +12,14 @@
>   
>   /*
>    * Type of the node. The error-counter nodes expose reliability counters for a
> - * hardware/software component, and telemetry nodes expose an interface for
> - * reading and writing telemetry values to a device.
> + * hardware/software component, telemetry nodes expose an interface for reading
> + * and writing telemetry values to a device, and retired-pages nodes list the
> + * memory pages that have been taken out of service.
>    */
>   enum drm_ras_node_type {
>   	DRM_RAS_NODE_TYPE_ERROR_COUNTER = 1,
>   	DRM_RAS_NODE_TYPE_TELEMETRY,
> +	DRM_RAS_NODE_TYPE_RETIRED_PAGES,
>   };
>   
>   /*
> @@ -28,6 +30,21 @@ enum drm_ras_telemetry_field_mode {
>   	DRM_RAS_TELEMETRY_FIELD_MODE_WRITE = 2,
>   };
>   
> +/**
> + * enum drm_ras_retired_page_status - Status of a retired page.
> + * @DRM_RAS_RETIRED_PAGE_STATUS_RETIRED: The page is reserved and out of
> + *   service.
> + * @DRM_RAS_RETIRED_PAGE_STATUS_PENDING: The retirement is queued, but the
> + *   reservation is not complete yet.
> + * @DRM_RAS_RETIRED_PAGE_STATUS_FAILED: The reservation failed, and the page
> + *   may still be in use.
> + */
> +enum drm_ras_retired_page_status {
> +	DRM_RAS_RETIRED_PAGE_STATUS_RETIRED = 1,
> +	DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
> +	DRM_RAS_RETIRED_PAGE_STATUS_FAILED,
> +};
> +
>   enum {
>   	DRM_RAS_A_NODE_ATTRS_NODE_ID = 1,
>   	DRM_RAS_A_NODE_ATTRS_DEVICE_NAME,
> @@ -73,6 +90,17 @@ enum {
>   	DRM_RAS_A_TELEMETRY_ATTRS_MAX = (__DRM_RAS_A_TELEMETRY_ATTRS_MAX - 1)
>   };
>   
> +enum {
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID = 1,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES,
> +
> +	__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX = (__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX - 1)
> +};
> +
>   enum {
>   	DRM_RAS_CMD_LIST_NODES = 1,
>   	DRM_RAS_CMD_GET_ERROR_COUNTER,
> @@ -83,6 +111,8 @@ enum {
>   	DRM_RAS_CMD_TELEMETRY_GET,
>   	DRM_RAS_CMD_TELEMETRY_SET,
>   	DRM_RAS_CMD_TELEMETRY_LIST_FIELDS,
> +	DRM_RAS_CMD_GET_RETIRED_PAGES,
> +	DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
>   
>   	__DRM_RAS_CMD_MAX,
>   	DRM_RAS_CMD_MAX = (__DRM_RAS_CMD_MAX - 1)
