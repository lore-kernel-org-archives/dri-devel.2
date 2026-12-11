Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76393606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R+hJzD8r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EC79113569;
	Fri, 11 Dec 2026 19:54:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1ABCF113569;
 Fri, 11 Dec 2026 19:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018893; x=1828554893;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=myv4sucTDaOLtox2TMaekoiiOf/G5Mem5KZyl/1cF0o=;
 b=R+hJzD8rIPGeJe+mmWidI+yjhd0q+4Q6p+4GoiKLpZ5BK1yH+g/+QxXU
 HGHc2ULctxCQzI3X9bkfwpk6paUcAd0jdiijKy3Kc7D06HXTq3o96UAPF
 aMsmyQo+GhPXYAJzcDDKKMz3Byq+GgbPUftdEdHfcpNPe7se/BblPdEnk
 O/ubl2nJqqX+Cc6rxr0FaEJwyq/8uWm3aaj0jF90NftFzdN2CoPAVKEhA
 vcxjZ8wzm1JB1nevR0ywwQHKexnk+1LmTB6leM+68DN8HYSYvQrcNp7U3
 ZXi5ns413j7s5JiscverSdIhbdn1mqgUOjcjgtsO5DC32pd1AArMbaxPV A==;
X-CSE-ConnectionGUID: hdM1NHffT+aOJtvX6OzN1Q==
X-CSE-MsgGUID: M5jUnVCdT7mIdql7MJ/vqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5958379"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5958379"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:54:52 -0800
X-CSE-ConnectionGUID: YN8K7WspR9inGb2w/oZqZg==
X-CSE-MsgGUID: rw2sFxfXTXWOdwDVDmYrUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17597974"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:54:52 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:54:51 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:54:51 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:54:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DgMIc7twt5Ui7YpP+vB3f2O8uzIttOlJo4UIZeSz3EDXGmuiyAileuz0jvr7U7OzcWEdsjbtP9aJLX5SB5FqEPz/uyXlDuqeWuk/Z2W7M0UfFL6xNGrbOSS1InR0H0gTE6XjTfZnZdxlv3hXst9Qgonn61mDvSZhYM4TP7ZYXO4DvLCO41Cox5c92G1nj5LK293PNMp1NA/xpjhn9trGpq3BW6/hzbqN9rdgyzOAGE/dJEkM3cY7XmnsFwi0uSOonQD1AolBKmxAvjnX9Q9uZPDo5RdO8l+CyZOZc4ympqexAksaxNrSlJ65r0Uuqm97aurVda4E/VeTlcXS4qz3iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=myv4sucTDaOLtox2TMaekoiiOf/G5Mem5KZyl/1cF0o=;
 b=Xkq9fs5pJMCOJiFi4GgiMDx+AIH75ig5VCjGWf0+HBX5jfTDAT75I95zcBx+BHyfK1AeMHz1/bkIeOsHH3GKMeXtAuL1866UIMkLrd9xHQqnkCpFxO/5I/gZvS/iToX+SXNcvi7PXBfR/d5B6MtZ1ysbAi3n/nBbceqdzDhRxxnD3dW/yWEEF3oiz32WqTZkzh7HyREk6AEu0+wCIN/Vp95gVXcKq3hMqAOsTLF3/uBEjUMWZRzKTxQvFG6Z8yPP5QfP5Wb0jMBN1XhifLsl1qf/3HYkE5FRR+Djt4/7LikTQt8L8vAn/IgBrmVF70xQ60R8XgFPoV5zacUzOiCsZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV2PR11MB864032.namprd11.prod.outlook.com (2603:10b6:408:3a9::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 19:54:45 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:54:44 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>, <netdev@vger.kernel.org>
CC: <intel-xe@lists.freedesktop.org>, <linux-doc@vger.kernel.org>, "Donald
 Hunter" <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>, "Riana
 Tauro" <riana.tauro@intel.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 3/3] drm/ras: Clarify that retired pages are offlined pages
Date: Fri, 11 Dec 2026 14:54:35 -0500
Message-ID: <20261211195431.3860301-8-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211195431.3860301-5-rodrigo.vivi@intel.com>
References: <20261211195431.3860301-5-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0214.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LV2PR11MB864032:EE_
X-MS-Office365-Filtering-Correlation-Id: 612e91e4-c59c-4d1f-7142-08df57c09a74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|10067099003|261102123227099003|261026140227099003|261022113327099003|261021121427099003|261022105027099003|261009223027099003|261022115727099003|261021135927099003|261021123027099003|261021130227099003|261026121527099003|261026130827099003|261028144727099003|261022075727099003|18002099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: XDm7OPGbGUhnIVHKK9zuxF/V3kWuYUrQf0a3oeKPKfBRh+d52G2LILRZydf6t8tWE0Yf769d3V5powYYRhdt1fcwRI4qvDMXCQqN5VIhbE18sq1zAaaxrNGnLlMr14hlZHjA4rvRJK+DDg+X1OVSHmao0+ZxqM48WJ/IqrJcxmF5R4BXU8JDwoaT9R85LB0RPKWSr8B3vd8fHRd1FVYS5Y/x/e5TeFxolDazTtWvcj2ogQef5PX4OCQHFKY8JaB1OF5imdmNooEWYYFFCY4s3zN0iqN3P7GuYrTo9ILUqO3XiV3w78XvmD/g+jjKQbyBZgUMR9h3zMMtPdLkOKlSM/vf1esmpiwoVk7PwFKGBICcTpxHNh7ZSLXw72g+saXB3enroThnpPVu/VxZ+eOztzy9cBiKhW6r+pfIztviAMcGRYuQekrOkP4U2nC7yHhweyF9kEFVosoScwAK6YWFltEBYQ+XIh9bjiGg1z/176XTUdRadEBbtWgcHsZsGZOyMAyeK7Nri63VE/T5GkCN8bLjZrb4qRkiRXzLFJpROAOqf7rjB1sjhkGI9qQgl6zk1JQ+JmcPqwBBCUZlNLITUBgBB3BvQgR4GQ8Bx+1iJraRI0+v/6IwpBCx3y1i9j+6SrBYUwxLERgB+132DW4QcHY714nc9U7qRNprFm2qlPU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(261102123227099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022105027099003)(261009223027099003)(261022115727099003)(261021135927099003)(261021123027099003)(261021130227099003)(261026121527099003)(261026130827099003)(261028144727099003)(261022075727099003)(18002099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dlNST3dSY3FxMVQzWE5jVmw0K2I2S1RXRk5STWNvZzdBKzk0OUpPd0hRRy8x?=
 =?utf-8?B?aGNRSXNQbGhLQmZvcVRQRncya2xjR3RNN3k3akNVaEVYK0t4OG9IbFYyYjZK?=
 =?utf-8?B?ZHQxRXdMejlEWmJHaU1MSlJ6ZHJzblN3T2VQYjltWCtWVi80djRUZHUxaWlF?=
 =?utf-8?B?ak5PQXdianJHYkZVb0JlSjdRUkZ2bVVKMCtoYTJjZ2FxcmRMT0VLZi9BZHVD?=
 =?utf-8?B?NmptL2ZLK3JDQXZpMkNRSjVoMHdwVjQ2Nm0xWEg0S0dZQ0NEaWxHcFp6cUdu?=
 =?utf-8?B?Y3JWVkgrMU84NEJ2dXlEcS9SVWhvb2ZRUmlSbVg4VEMzR1JBMEVxdXUyZUpi?=
 =?utf-8?B?Rk5MR3k2SytEdHpSUnl3UE9kMHF0RXR3c0VsSnpjWk5uUzJnZ3JMRzNTalkz?=
 =?utf-8?B?MklPM1R2dUY5NDVRc3krZnB4Y28zVTR0S04vNXNzVmM4UkczbVpnNDNCZWNU?=
 =?utf-8?B?VUlhQmQ0SVNTdEwxeEo2WGoyTEtDZk1zVEtXcEpMSVVjZWY5ZWUvaTl0a09n?=
 =?utf-8?B?cXlVWm1OL2FITjJ3V25NSG9wZFB4VklxRXZzS0p4Z0dRbm9sQU03SkJkeFlp?=
 =?utf-8?B?SmJ2N1orYjUxdkd5MEtScFErdkJiVFpJMlczMVdISUhjamREWGxyVkx0cHpv?=
 =?utf-8?B?SGlNRWdRZDRZNnk3U1QwYkNreFZvcVI4c3MwMkYvSGM0bnd5VzF2REtpOE45?=
 =?utf-8?B?amZZOFVrSDBTNjB4YUVxSG5KRG1xeXhZLzBseHV2Tm5iVEFrZ3hsclJuVUtF?=
 =?utf-8?B?TFNKSk9VQkw4ZnZLeGRDVnZsREFTZlNXZEpmV3hoM0x4TU8vUlduKzBKeWV2?=
 =?utf-8?B?V1BCUFh2YngwTXM2RVhyNENBTGNBN2tOZ1daQ3B3ekJ5U3hOZXBwQlVXcXNT?=
 =?utf-8?B?aE5KTVlNME11SlNReml2UGdUMnNYc2dadDA3UUFKZ2kzUGd0bFlhTEk0UTIy?=
 =?utf-8?B?UVVHWVVJMm9WYnpRN1ZWYlJJL0hwbTQ4YnovNDJiMVBtZjFrck14ODN6ZFkw?=
 =?utf-8?B?eks2UkJzc2NPMXNJK1dyYjFXcW44UHc3RzZ0WitZMEsyUjhxSnlJSTJqbFpv?=
 =?utf-8?B?Szg4MUh2cXlIeVFmMk1jSGkrcEhicXpWOWhTK3dGdWVVRmhxcG95Zzd2RGJw?=
 =?utf-8?B?Slo0QTVCc0lQODlaTWc1R3JheVRTd1dkcithaEpDTk9LRzJmWHI3Y0h4MFpH?=
 =?utf-8?B?clZhWnpyanRRbzRhaUZTN096WVV5dXMwMGhiRW45QVB1T3RFTXppL3NWamFZ?=
 =?utf-8?B?cHRuMHExY1dMUW5na0JIcVNHbXRPZEF1bkpEUTc5Qk90Mmk4dk5rLzFkV1Nm?=
 =?utf-8?B?cXhxN0tEN2ZIcnVSL2xsbUZjdndUZ3pVa25ueTdCTDhHYkxLSk1kekRQWE5N?=
 =?utf-8?B?TWRZUTRIYnVqMjVLZS9lNnJyVm8rRFJ0WGNNTnhhNWpEMU1hbklsVllHMmpD?=
 =?utf-8?B?dnhwQWEveGhMOXhnUXBkMG9VazE4WHR0WHM2T0hNUXIxQ2tvNTJFbjh2SnNY?=
 =?utf-8?B?bUlVT1gwUWt5am9Wem9EU05GQnQvakFnYzBuM1VoZC8xdGdneDg4OFhGblRr?=
 =?utf-8?B?ZTllTGtEMEpJdGdaR1JxY3Z5N3dpNlYrd0JGRFRobkc0eHRRZkxPVTVHYXd0?=
 =?utf-8?B?MDNvTkh3SG1pcVFtcnAzSFJvMTYrb1p0dVJFaHdNNkI4OTMybG9XbHBLUHRn?=
 =?utf-8?B?WEpLdVh3aHhDWXFUaGNJMU95QW84WWx1UUpUa2VObWFXRWhFUFlvZ2RpQ1FS?=
 =?utf-8?B?Vjg2UGdUY0pTeU9OSHlYemsvY3h6OUUxWVVqT094MWlmeUxBWTF4L1pKR1Bq?=
 =?utf-8?B?NXE5NDlYRmtWcnR5MWwzbWhsNlNnNUQ3ZUYvc2FBclFmcVBzT3NFYmpNbmZz?=
 =?utf-8?B?aG5OWWVPRzlrSEU0M3FsczdTNzZEaFgva2lQRnNZWGE2cklRbmJKdDcxWGJ4?=
 =?utf-8?B?clptQ0lxb1QxNkczcVRzV1RPc29hMENOUzBBLys3cWVJVjl5MU5RZGNUejhs?=
 =?utf-8?B?RDd0VDFRSGpwWFJzd04xaTNUVUlJYjNQcjZTVlRwdVpidW5pSFRaZEtCSmlD?=
 =?utf-8?B?MVllVzNkMkEveUJUNG4waFlRbkZPaTVWbVl4VTFJdnhKOHl5b0drWEJDelNw?=
 =?utf-8?B?SXJ3UkF2NnNkZk1qZUZGbkdRQUhpQkdaM3g1TGkzU2ZYVlhKejJLNENEeWFk?=
 =?utf-8?B?dy9XQU5LbmE2YVc3ZW41WE5TbnFPejhVM2J0UjVHZTRybmlGL3Z0NkRIejhE?=
 =?utf-8?B?d2tIUUk0UkJIQyt2cS91SXYzZHNhMjVXMnZhMi9zQm01KzFISllCajFtNjY2?=
 =?utf-8?B?aGpNY0pZek1jdnVsQnN5QjVrR3pUUmFnVE9jeEVIUXdZdnh3cCtqdz09?=
X-Exchange-RoutingPolicyChecked: AI+LO7iYu+P9bFJh6aaAwyfMCtJ3djNjMSYR0OHPsPtRgTW1dYhILYlHGIKveQs14zXMMZ14Ga5+PPqISb9ZNcYkElQs8c0xV7iI28DRgSsChGlhpLoimrODcDNnu72+eEbEltiiF5D3YvuI6k/+kyy/wPGp7HxNXtm2ULj75wXD5F/RnISmuZfrH5ZA2e7Y2KUJDLAzeYPaVDZOtnyIF8BOtX6jcrZExoNpyyfcjT8xmnbmdew9ckInUfr5PNgq7/+76lxfiVGWSfQFsangehgXLFzG4tLEtcv3dHz8KvE2UNKukb/7jew2nG6Y1P//gPDo5rbhIpEP8lHT18XndA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 612e91e4-c59c-4d1f-7142-08df57c09a74
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:54:44.8503 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: utycW+TNsDiobj7sqEsjzZcjqPLIVc2/6BlZdO00G/09sujTKtvHHiL16CDBixbJ784td187zvwudGQAxOBCsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB864032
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Say in the documentation that a retired page is a page that has been
offlined for good, since offlining is the more common name for it.

Cc: Simona Vetter <simona@ffwll.ch>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 Documentation/gpu/drm-ras.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/gpu/drm-ras.rst b/Documentation/gpu/drm-ras.rst
index e57b4048b5e4..544ad9e38303 100644
--- a/Documentation/gpu/drm-ras.rst
+++ b/Documentation/gpu/drm-ras.rst
@@ -32,7 +32,8 @@ Nodes
 Nodes are logical abstractions representing an error type or error source within
 the device. Each node has a type, such as error counter or retired pages.
 Retired-pages nodes list the memory pages that the device has taken out of
-service, with their address, size and status.
+service, with their address, size and status. A retired page is a page that
+has been offlined for good: the device does not use it again.
 
 Drivers are responsible for registering and unregistering nodes via the
 `drm_ras_node_register()` and `drm_ras_node_unregister()` APIs.
-- 
2.56.0

