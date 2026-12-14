Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B27606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TI+PIVwa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C55710E180;
	Mon, 14 Dec 2026 07:58:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93E8810E0DE;
 Mon, 14 Dec 2026 07:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797235124; x=1828771124;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TY+f6KJ7Wd4gmJM4IgZUL+9nwYWqQa2YNw0M8TIdui8=;
 b=TI+PIVwaOFPh/rvTxlmSerDTfmDSzZCeLMh81oKXqjHxj5zfGAU7jkrl
 Q8ud0ok8KH/0tPjJB1eneR3n4f6i9BdB0gHQrNW6AjYNr/J7LTBFsuEKp
 SAC9OnR14s52Tg4HM9LURNsnnxgjF5uLWuG/nrNVOH04RQBBESrO82dMi
 nYViskZok+OUf4dbTvcq2uoYsx64Rg0WsaslIJ7ib2WBQCwFgY+d8AY2y
 nE/qA1lE0wsBW7+QSNcpgo/p/ka7OWNeikNp10JBixpWiyE+O6CZQojg4
 Lh/14ETijx/qly2mtzNM+FOabxSm+x0ItshvmrFrneZnn/c8QPPyFs/AJ g==;
X-CSE-ConnectionGUID: dsORg7McQt2EYRgM+fDghw==
X-CSE-MsgGUID: 0xNBRt1OSnG9P0E3B7IKRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6163679"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6163679"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:58:44 -0800
X-CSE-ConnectionGUID: tvKnmSTUTZ+Ut08LrD88LQ==
X-CSE-MsgGUID: HSBRCaBvSgKBYSLqX9BtCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="8059909"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:58:43 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 23:58:42 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 23:58:42 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.16)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 23:58:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZLPvIawygU8ayA/MGbZsQu8QL4b4ZzSYAT59RwS7S0YO3Ch6BeU9KCjkGCFnhqzBWp0yrcB1rMOSTOQGbf8VVkbF8iZMlZWzEJyVHsy3KRChIIhDmikUzMe+gJYMyrE8NC5atRrd6wcJtNt5hOPcKErUXW3aOjl9SoujTkXcPAdU7iabhBnDH924asbC/xxeOYc76xKhPGz/AbIC3juDp3++unqsCEFH/gkrVeoNMwC/UDb4f+VSxQoESnZ4RaNgfEQ5BuF/9OIihPaCJ5XW62r122zmILHjIb9j1cg1HOSV/hzdDlJRzKCJ1qQ5p0nq5SlAr1eash9zq1KJFlND1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TY+f6KJ7Wd4gmJM4IgZUL+9nwYWqQa2YNw0M8TIdui8=;
 b=JCEbg0SzQgK1wusBdrCy+GyB0HcNxK34BIDsPR0pSsMnwcH7GGgRVepSWvC4Ju9ZRk7Jti0x3KuWKf/jjO10v2dp8f7sz/7pPrwUt4WqU3hheMS3bxgl7s74c76uW/id4Oo/dG8hcE51mhmW2xL5AEmxmpihJ/5xBVM4PInI7SyB3Wj4Sc87F8GuNB+dxvDaEgk6iSzfqLO+I20slbONEQ2UZjGL6uOj7ymkJkji42sS5JOZ9Mt2zKlJo6CCuqEEqJ+QrzEjvMtWxh7VWi0egahqlHTzRuRwq8w+i/rS4uBVg7UPCqm/zoOwjB2OIqhrf72YnaVHP18zbD8rq+6coQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN0PR11MB5709.namprd11.prod.outlook.com (2603:10b6:408:148::6)
 by DM4PR11MB6065.namprd11.prod.outlook.com (2603:10b6:8:60::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 07:58:34 +0000
Received: from BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c]) by BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 07:58:34 +0000
Message-ID: <30af5692-c399-4ace-883f-6d036ca39672@intel.com>
Date: Mon, 14 Dec 2026 13:28:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] drm/xe/svm: Fix VMA lifetime during AUTORESET
To: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <himal.prasad.ghimiray@intel.com>, <rodrigo.vivi@intel.com>,
 <tejas.upadhyay@intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
 <b061dd184948a562c85eddb86eaf6dcdbc8e702b.camel@linux.intel.com>
 <axnc3xcRApMeBAjx@gsse-cloud1.jf.intel.com>
 <a956422417be50cdf0def0bce4defded6cc5ded4.camel@linux.intel.com>
Content-Language: en-US
From: "Yadav, Arvind" <arvind.yadav@intel.com>
In-Reply-To: <a956422417be50cdf0def0bce4defded6cc5ded4.camel@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0003.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::12) To BN0PR11MB5709.namprd11.prod.outlook.com
 (2603:10b6:408:148::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR11MB5709:EE_|DM4PR11MB6065:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e83c21d-f9c3-4e95-01cc-08df59b80d06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: b/H9G1zqnpcBUQOmDpp0X25+ELCuoQJSji1NPwB9QAQYU1GqXYKOYoYKWkEnzoZJ4ZojVg6eEvGeJYvDW1soSXr9iZQm5edpGJ0dnhOlNRb2z7jCGRHarE0t6gG3mXnQjR3t1C3/ZWVAgxyXJ+pDO84sDEbx1BXQABwTxQvcOUZymrbzf9wJDUfbtcYicGGkYAAFQx0JJ+0cj4l6eARPrvXJjnRabBBYAvAQIzh9lNcc/PfSgfj4P6gNKTXGrRccJNA2y1EYMFXIJhhl1EGaT58hn8Fcxwqx4DynQ5hkh4WR4it72ubUIdGiQqvLdiuQv2tHfrDoQthX2KL39Pb37GiMVDU1mI5jzLY0GgZ3rerJVSo6Y5jCuUqxsuhSX5Swh1X6gsexPV2RchsP4EpRRgnYYqtEbFwkJQ3ckXPQtNgRK5Fxy8Bz8X1Nq2c/1OOnt1TECNFUBaXbaRv4NxdsYjFxf4i7jZL1/VGfTbJloT0b1BpQ43uvHW/UuMyO5OEvK0+PbICUGpUwZ+obVsBjpoZhTPrqgi6Ncv45u2TOrJ48FIG1IRKSaBKmhkNX/jDnyDv25AwLNl/nXsULD5lV4594RYgOd4M7uToxgqDxT4Z006q+naJOIypOQzxYUnjJ/0CuHNDBmeMg30AXQqFiEoumzMvh0dUBo+ugArsDv0c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR11MB5709.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Tk5sdTFOanUxRC82WHlrRWJ3N1VKK1pYMThvbTh0KzBWMDBnNTdHWS94amVH?=
 =?utf-8?B?NDRNNjZETDlYMHRKWmhmdG5hWC9vM0hZQlluc0pzL21rc1JjNEdsYmdJQ05k?=
 =?utf-8?B?RVU2eUM2Ykw5TzBnMUFjM0tZSWt2REVrWksxYjArVmplZndtWEx6bnF2Nmp5?=
 =?utf-8?B?OW9WL1ZJYm1TR2dHODhORHNsRGN1RjRSY0RQY2NIUTduM0ZLajY0UTN3U2R0?=
 =?utf-8?B?YkdHUS9HRG4zMmdqc2ExNHdBSnk3cUJmZE9JcGovRFdZOGJoeWZBeTlpaCts?=
 =?utf-8?B?Tk13d2svVFdDMWdrSHVzaFZTUXBVc1FqYUE1YXpGaFRlY05NaW05N04yMG9x?=
 =?utf-8?B?M0pZYzltcWRHNVQ1dWZpbCtqMGhWZmxFRVBrbHRNMm9zWVllSkNCWGViMy9a?=
 =?utf-8?B?V2FyRW0vMTNVamV1M2dMODA4Wm1MUE5YQ2dXeTB3bnVHcXRCZmdkeFovTmhs?=
 =?utf-8?B?WW83NUFkNmlHcU0zSDVBbUVuRjc4OUxqUnFDeG95VDd1OW5yT3NjSGpyVDBv?=
 =?utf-8?B?ZEdlQzNtZTRjUDdJQVVSNmtqZEtvZ1VYV0lkUDI0cWNibXMwZGgzdG1YRHVy?=
 =?utf-8?B?QXZ1djNLMVVPYm5neWZlZ3RnMzEzYk01SUZJMHZ5VkptV05nNmxKdUJNUU1r?=
 =?utf-8?B?Wk5scnpxSU5taGVWYjJWOVJFdC80QzJ3d043ZUpOYlo2MlVwdFJXcm4xakFX?=
 =?utf-8?B?d3pid0dYSCsrRkdacUVXM3ZtVm1SMVlyb09pdHFzUnpQaFJENytpMHpSZGZO?=
 =?utf-8?B?QVJGVlUrdk82Q3ptV0UzenRaS0ZjRzlMU0w3S0JabDB5TnQ5RGdRTnhTT2xO?=
 =?utf-8?B?K3puVE5ZL3o4dndtckpMVE00MlVjVVlpb3J6Mjd4SU5qN1VmN3R2WVorazdH?=
 =?utf-8?B?SmNRdmZKZGxRSjBKUnlMZUVkSUxQUGZXb0JkMmQvajJCWHhaTk5jeVFNdElu?=
 =?utf-8?B?b2s1WlRTc0k4N1U3QnROSGZSR3FQK0ZSNXIvTlE1L2UrWUxOM1lrWVNERC9U?=
 =?utf-8?B?cGxtb1QrbHhYb05zQ0p5Q1EwNDV4U0ZVaGl2Qkh1OVJDdS9QV0MwaWIwY29Q?=
 =?utf-8?B?S3A4a0hwaHh3Nkx4S05LVXBmNFcxSC96dUc4aW5wVVhGTVpYekRPY2dLekk0?=
 =?utf-8?B?WU16YW9oVzloaXlMSmNFZVVpalJnZDV0aVpaMWpmb2tvbk9HejJySUZYWktW?=
 =?utf-8?B?bnc5SU1TZE1ncG0rOFZXWkVoRktyaFNpRi85ZmdaSE1vWFNnMmR4M203NjRY?=
 =?utf-8?B?eFh4SXR0ZTVHYmp4Z2tHTzlQMFVhUFF4c0Rvd3RoNGJkY3E2K1NDVnQyRFJJ?=
 =?utf-8?B?Uk5rOW1rZzZqa0p1ZnZjOGZ5OG1JVjFqenB5OWlqdzJpYlpLdXM2ZVN5QmJZ?=
 =?utf-8?B?N2F2dDZKZnczYXZNWWNEemZsM2NYcHJqQXp3TlN6a3FSTm9FY3BPTEhLb0k3?=
 =?utf-8?B?Nmg5OVV3T25OVUVWZ29leUpqR1dPbHBUbmhKNEQ4OU1HUDRpVW1IcWlMSSs3?=
 =?utf-8?B?bml0Q1BaSUpDcWdFUjgwbmJRM3VJaXJNY1BuVkJldXd4NUdRN3diRFNtaUM2?=
 =?utf-8?B?Uk50VDl1d1hHeVppSXI0SWJuRnk2OGt2Nlc2cmlZeW0wS2M0QktIb1hLdjZY?=
 =?utf-8?B?UXB3b1J0V2VCdmFPOHp3L3YvR2dpd1NIOEhDaEVHUmhlMXo0azRjQXlNOTNG?=
 =?utf-8?B?TGk3TFpSM3VRZENDRHBmc1M0TzlRTnpnWVJnVk5SL0JoTXRmQUhuZXJ4UDVD?=
 =?utf-8?B?QWQ0cG1VWEkyRzN5bFE5VGw0L3plOVk3cDA0bzhwMDFqSkIvMm5zaXFqM0Yw?=
 =?utf-8?B?VzVPbE1SNHkzSENTVmFOT1BGeTNxYjR0YzNkMGtEc2t4TWw4bnNnbnBSRXEx?=
 =?utf-8?B?VE1JWFJuZFZ2RjJxanZHRG0vTFJ4WkV0bjhZMGlXUkd5WU84b3NqTkUyc1kv?=
 =?utf-8?B?UmNPdnF1OGFsUDMzWDkzaThrdGFwRGxISDNhUGhoblVsam8vNUVLcWFkMVRm?=
 =?utf-8?B?SmFseGFJNlhTcEV4S3FqOENBODZvb3dSbDdRUW1HQ21uUVJPa0Z5NFpaQkRQ?=
 =?utf-8?B?UW5SdytpamRIbjZxRmZ3QUFHWXRqbzFJc3ZpM1hjdFkvN080ekZCcVM0SzU5?=
 =?utf-8?B?V21aQWFJSmU3dUxaUjh2cmpweTJidXlRWTNvaVUzTUtaQVVFa3VMSy9lUndp?=
 =?utf-8?B?aTRiU0IyVnE3bDV6WGNWVy9tU3FIWFhzTitpeUtOa0RUTkFjUVRTWE5JRURM?=
 =?utf-8?B?RFVwWWxHK3ZJOVNyWHFkdEgxcE8wSnBaVUpJdGVQSVRwT2xjcXJVVzlFRldR?=
 =?utf-8?B?dnZEcHRZeXpEdlU3UXlOVkx2cWVrVFlubGsxNEFNeXV2NEFPOVBTZz09?=
X-Exchange-RoutingPolicyChecked: o5KZNSQsXZRxGGAnRSBljIMP/O0PWmTwyYo5WdVk3oMJXKdinCJPGopoCuF8Qtml04W/1FVeZLRp58hpyIUrDi+84vF4AzFO56TFq6OXNdJLrh0aPdKkZwZEI2P2FCXnyo3HDTXQzWdAZtTMJSVO12hCvugUx3FvH9A1nxU3xRCmUkhiltI0xcqzGMtf+F1wPM9ATE1hQYgc6w7ZzFAhA8d43oS1Qx2/3Kwyvp+dDUtggdIZN8vWhuqb+AHDJtuHg5D3GG5A66D0GgbJSDam7H+hV/KL+Cab0a2vXFGu0+bCew/holEE3OwoektNn2/jhHKBEKKnwb3dxdcVced5Zg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e83c21d-f9c3-4e95-01cc-08df59b80d06
X-MS-Exchange-CrossTenant-AuthSource: BN0PR11MB5709.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:58:34.1515 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bd3z+gjvqUqi6oXyzPCETWxIGGCkimFkk+lO+upaCfWx3mx0UO+tkvhDiaomGmk2uqoepevg4hahduGPGyH4zA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6065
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 10-12-2026 18:42, Thomas Hellström wrote:
> On Wed, 2026-12-09 at 14:57 -0800, Matthew Brost wrote:
>> On Wed, Dec 09, 2026 at 10:35:42AM +0100, Thomas Hellström wrote:
>>> On Wed, 2026-12-09 at 14:07 +0530, Arvind Yadav wrote:
>>>> Fault service and SVM garbage collection both take vm->lock for
>>>> read.
>>>> AUTORESET can therefore replace and free a VMA while a fault
>>>> worker
>>>> still uses it. This caused a KASAN use-after-free in
>>>> __xe_svm_handle_pagefault().
>>> Wait, we shouldn't be modifying VMAs under a read VM lock and then
>>> patch over that with a refcount?
>>>
>> The locking scheme is that the garbage collector lock + VM lock in
>> read
>> mode is enough to get exclusive access to the VMAs for modification.
>> However, if you destroy a VMA that another fault thread holds, this
>> becomes an issue.
> But the vm lock is essentially there to protect vma insertion and
> removal, and whatever VMA state needing protection? Isn't the vm lock
> in write mode when doing this a strong invariant we can't violate?
> Meaning that the vm lock in read mode is enough to protect a vma from
> removal?
>
> Now vma tree traversing becomes "Yeah you need the vm lock in read mode
> and to avoid the tree structure corruption while traversing you also
> need the snap_mutex which was originally added for traversers that
> couldn't take the vm lock, but the tree structure may still change
> while traversing unless you are in the garbage collector, and you also
> need a vma reference when you drop the snap_mutex so the vma doesn't
> disappear under you".
>
> TBH I'm very much against this. Such things makes the driver
> unmaintainable even if it happens to work at the moment.
>
>>> Wouldn't a VM lock in write mode fix this?
>> My suggestion was to avoid taking the VM lock in write mode at all
>> costs
>> in the fault handler, as I didn't want to mess with the locking.
>>
>>> Refcounts in the VM is generally bad because IIRC vma refcounts vm
>>
>> We certainly have a VM ref in the page fault handler, so I'm not sure
>> what the downside of holding a VMA ref would be. Both are transient
>> refs
>> held only for the duration of the fault handler.
> To me it sounds like a workaround for not wanting to take a proper lock
> for a potential latency issue, trading maintainability for
> optimizations which was why we abandoned the i915 driver?
>
>> If we really don't want to refcount the VMA, another option is to
>> copy
>> it (or a subset of the information we need to resolve a fault) under
>> the
>> VMA lookup lock. I think this works, as AFAIK the VMA is a read-only
>> piece of memory in the fault handler.
>>
>> The general idea behind why all of this is safe is that if the VMA
>> changes, e.g., the garbage collector runs in parallel with a fault,
>> an
>> MMU notifier will have fired, and the fault will restart + we should
>> look up a new VMA. The only thing we need to ensure is that our local
>> VMA memory doesn't disappear out from under us.
> ...and that it doesn't break when someone in the future tries to change
> the code and doesn't see this and that complex locking rule above.



My  v1 used this approach. It kept backing collection under the read 
lock and deferred AUTORESET changes until the caller could take vm->lock 
for write. The fault handler then looked up the VMA again before retrying.

I agree that keeping VMA changes under the write lock makes the locking 
rules simpler and easier to maintain. I will rework v1 and resend the 
series.


Thanks,
Arvind

>
> Thanks,
> Thomas
>
>
>> Matt
>>
>>> which refcounts xef, which the drm core typically expects to be
>>> freed
>>> after close completes because then the drm core drops the module
>>> refcount. Extending the refcount chain further will make this hard
>>> to
>>> follow and fragile.
>>>
>>> Thanks,
>>> Thomas
>>>
>>>
>>>
>>>> Following Matt's suggestion, add VMA references for fault service
>>>> and
>>>> SVM prefetch. Replace VMAs during AUTORESET instead of changing
>>>> attributes that readers may still use. If a fault finds that its
>>>> VMA
>>>> was replaced, look it up again and retry with the new attributes.
>>>>
>>>> Also flush pending SVM garbage collection before querying VMA
>>>> attributes, so queries see resets from completed CPU unmaps
>>>>
>>>>   ================================================================
>>>> ==
>>>>   BUG: KASAN: slab-use-after-free in
>>>> __xe_svm_handle_pagefault+0x297/0x1460 [xe]
>>>>   Read of size 8 at addr ffff88813f879b70 by task
>>>> kworker/u65:3/3115
>>>>
>>>>   CPU: 0 UID: 0 PID: 3115 Comm: kworker/u65:3 Kdump: loaded
>>>> Tainted: G
>>>> S      W  O        7.3.0-lgci-xe-svm-22oct #16 PREEMPT(full)
>>>>   Tainted: [S]=CPU_OUT_OF_SPEC, [W]=WARN, [O]=OOT_MODULE
>>>>   Hardware name: ASUS System Product Name/PRIME Z790-P WIFI, BIOS
>>>> 1002
>>>> 03/31/2023
>>>>   Workqueue: xe_page_fault_work_queue xe_pagefault_queue_work [xe]
>>>>   Call Trace:
>>>>    <TASK>
>>>>    dump_stack_lvl+0x91/0xf0
>>>>    print_report+0xd1/0x610
>>>>    ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
>>>>    ? __virt_addr_valid+0x1b2/0x350
>>>>    ? kasan_complete_mode_report_info+0x6a/0x210
>>>>    ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
>>>>    kasan_report+0xa3/0xe0
>>>>    ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
>>>>    __asan_load8+0x8b/0xe0
>>>>    __xe_svm_handle_pagefault+0x297/0x1460 [xe]
>>>>    ? lock_acquire+0x1b0/0x320
>>>>    ? xe_vm_find_overlapping_vma+0x88/0x310 [xe]
>>>>    ? __pfx___xe_svm_handle_pagefault+0x10/0x10 [xe]
>>>>    ? rcu_is_watching+0x21/0x60
>>>>    ? __mutex_lock+0x1172/0x18b0
>>>>    ? find_held_lock+0x31/0x90
>>>>    ? xe_vm_find_overlapping_vma+0xa1/0x310 [xe]
>>>>    ? __kasan_check_write+0x14/0x30
>>>>    ? __mutex_unlock_slowpath+0x10f/0x660
>>>>    ? __pfx___mutex_unlock_slowpath+0x10/0x10
>>>>    ? mutex_unlock+0x12/0x20
>>>>    ? xe_vm_find_overlapping_vma+0xa1/0x310 [xe]
>>>>    xe_svm_handle_pagefault+0x5c/0x140 [xe]
>>>>    xe_pagefault_queue_work+0x19ad/0x2450 [xe]
>>>>    process_one_work+0x5ae/0xdd0
>>>>    ? __lock_acquire+0x58a/0x2820
>>>>    ? __schedule+0x22a6/0x3670
>>>>    ? __pfx_process_one_work+0x10/0x10
>>>>    ? __pfx_xe_pagefault_queue_work+0x10/0x10 [xe]
>>>>    ? assign_work+0xe4/0x1d0
>>>>    worker_thread+0x3b4/0x6a0
>>>>    ? __pfx_worker_thread+0x10/0x10
>>>>    kthread+0x204/0x250
>>>>    ? kthread+0xf1/0x250
>>>>    ? __pfx_kthread+0x10/0x10
>>>>    ret_from_fork+0x465/0x6a0
>>>>    ? __pfx_ret_from_fork+0x10/0x10
>>>>    ? __switch_to+0x26f/0x740
>>>>    ? __pfx_kthread+0x10/0x10
>>>>    ret_from_fork_asm+0x1a/0x30
>>>>    </TASK>
>>>>
>>>>   Allocated by task 522570:
>>>>    kasan_save_stack+0x26/0x60
>>>>    kasan_save_track+0x14/0x40
>>>>    kasan_save_alloc_info+0x37/0x60
>>>>    __kasan_kmalloc+0xc3/0xd0
>>>>    __kmalloc_cache_noprof+0x2b4/0x6c0
>>>>    xe_vma_create+0xe3/0xe60 [xe]
>>>>    new_vma+0x416/0x540 [xe]
>>>>    vm_bind_ioctl_ops_parse+0xc3e/0x1110 [xe]
>>>>    xe_vm_alloc_vma+0x243/0xd60 [xe]
>>>>    xe_vm_alloc_madvise_vma+0x92/0xd0 [xe]
>>>>    xe_vm_madvise_ioctl+0x783/0x14f0 [xe]
>>>>    drm_ioctl_kernel+0x143/0x200
>>>>    drm_ioctl+0x419/0x790
>>>>    xe_drm_ioctl+0x9e/0xf0 [xe]
>>>>    __x64_sys_ioctl+0xd5/0x130
>>>>    x64_sys_call+0x2b5/0x27e0
>>>>    do_syscall_64+0xef/0x6c0
>>>>    entry_SYSCALL_64_after_hwframe+0x76/0x7e
>>>>
>>>>   Freed by task 17929:
>>>>    kasan_save_stack+0x26/0x60
>>>>    kasan_save_track+0x14/0x40
>>>>    kasan_save_free_info+0x3b/0x60
>>>>    __kasan_slab_free+0x6f/0xa0
>>>>    kfree+0x2bb/0x600
>>>>    xe_vma_free+0x5a/0x70 [xe]
>>>>    xe_vma_destroy_late+0xae/0xf0 [xe]
>>>>    xe_vma_destroy+0xda/0xf20 [xe]
>>>>    xe_vm_alloc_vma+0x304/0xd60 [xe]
>>>>    xe_vm_alloc_cpu_addr_mirror_vma+0x8f/0xd0 [xe]
>>>>    xe_svm_garbage_collector+0x388/0x5d0 [xe]
>>>>    xe_svm_garbage_collector_work_func+0x2a/0x40 [xe]
>>>>    process_one_work+0x5ae/0xdd0
>>>>    worker_thread+0x3b4/0x6a0
>>>>    kthread+0x204/0x250
>>>>    ret_from_fork+0x465/0x6a0
>>>>    ret_from_fork_asm+0x1a/0x30
>>>>
>>>> Changes in v2:
>>>> - Use VMA references instead of taking vm->lock for write. (Matt)
>>>> - Replace AUTORESET VMAs and preserve old attributes for readers.
>>>> - Recheck the VMA before acquiring an SVM range.
>>>> - Hold VMA references for SVM prefetch.
>>>> - Avoid the GC mutex for BO and userptr lookup hits.
>>>> - Flush pending GC before querying VMA attributes.
>>>> - Split the changes into three patches.
>>>>
>>>> Arvind Yadav (3):
>>>>    drm/xe: Add reference counting to VMAs
>>>>    drm/xe/svm: Fix VMA use-after-free during AUTORESET
>>>>    drm/xe/svm: Flush AUTORESET work before querying VMA attributes
>>>>
>>>>   drivers/gpu/drm/xe/xe_pagefault.c |   5 +-
>>>>   drivers/gpu/drm/xe/xe_svm.c       |  94 +++++++++++++++---------
>>>> ---
>>>>   drivers/gpu/drm/xe/xe_svm.h       |   4 +-
>>>>   drivers/gpu/drm/xe/xe_vm.c        | 103
>>>> +++++++++++++++++++++++++++-
>>>> --
>>>>   drivers/gpu/drm/xe/xe_vm.h        |  20 ++++++
>>>>   drivers/gpu/drm/xe/xe_vm_types.h  |  17 ++++-
>>>>   6 files changed, 186 insertions(+), 57 deletions(-)
