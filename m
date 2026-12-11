Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B500606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpK2vQSd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D36410EEE2;
	Fri, 11 Dec 2026 19:49:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DF1F11356E;
 Fri, 11 Dec 2026 19:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018564; x=1828554564;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=laYyy8eZpDpkl3aei2miKKJMBXc5IuDP7yyb5LsJYII=;
 b=RpK2vQSddVD0kQ4mQiayYNPjRVYJjtyNnJNOwcv+WEIIY+lwcQdF/BoG
 tPD7MmBPJq7HIDjPxltkM/lPqcabfqGYvXiZruwKBEZU8BghH5KrcP5kr
 dqznr7/pDcG/1SiO0VgwGywcFyGrXW/RKFc0RMOPOq+hydNevdNg9M8VE
 PKHcflns46EGeJkXiKNLyQ1olHNA2iYNGJqDE2ZrSbBBu0MjLaB0JYNd5
 B7IJNXgZ849wJfw/ITPKsye8jGVRaHK3XhG+sKS0o5sf3a4ymUugJcYBc
 kTvxJbWYJl3tcT3nu/91tVvuLPw57c9JsRlqXCLyZOkGCEHORxcfX4tCr A==;
X-CSE-ConnectionGUID: 6VUOr7d4RdqPV4FBRORYvg==
X-CSE-MsgGUID: T7coClGtR1yM0kZiOOmVMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="457123"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="457123"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:49:24 -0800
X-CSE-ConnectionGUID: MVuX5t35SGKrLY3g7/lIng==
X-CSE-MsgGUID: XXgpwp5aQuC/4kZ1a3niXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15860600"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:49:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:49:23 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:49:23 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.22) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:49:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X2ET/tb1wXPBf1v5M/WH0ixnIgtK3PSK3EC7erDGOexSAAg0mZsnZyJcZHMxHG72X1vctt10ZcOuV2QWtQ7vYLy45+Y7O6hoRyJkrNjikEcQiai8RJDqEkih6LhPAAoUBJVinSusyXhQxnnHWcKvFk1o5UM8vBt0bnuHnO8afGvILkSacmQTlFO8jFcfVLKwkbSxIbilYRdChOpkCU7f5yGJLsyba2XP/kHq0Pcgna+I6DJDHuuJTTVzPZamFY3hc4tc4cQJ9vIhim9bBYJnlK8Lm9KhZmI8uT5by3u92kIwnbc9BKdtsQWTN0XBHO6FZ8B7/ImMA5Pd4/p/0dH+og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=96vjbehwqKOpnvOy8IFBHNxbH2G2+dJFRMhxbqvIvjE=;
 b=dOY/agtyqfjPDDuHVMyVrKJFMz/rukDkUWo7CH0oBOmsLLHsAm5Pf1YfdY8BdvrqB3hRubzz8DTREU8VWWg/g0u5qmqiO5ZhypGWr6pmG/WUFpziufpiEBPQ3V04A9aPPLpwCfztjedc8eC22zXqi0SoYZVlzzkuDk4TQ3GWEhRcdyNCEmHHcCKIIv1iJp2QcEw/SoYDRezvURDdteJLzUiNmlKKFc05s+Y/1Y6JuMHpbYlFwqzWvPkSt7UrUxQxNedtvzkDmVVoSPfFxmXDngWKFD3y/owDT5Pnwyf6+Y1As0vsSz9JMZ4M5ZVdN5bVtQthjqZrfZB2XARsfQ+8Nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SN7PR11MB6995.namprd11.prod.outlook.com (2603:10b6:806:2ae::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 19:49:15 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:49:14 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <linux-doc@vger.kernel.org>, Riana Tauro
 <riana.tauro@intel.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Donald Hunter <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 0/2] drm/ras: Retired pages follow-ups
Date: Fri, 11 Dec 2026 14:49:11 -0500
Message-ID: <20261211194910.3856703-4-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0214.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SN7PR11MB6995:EE_
X-MS-Office365-Filtering-Correlation-Id: ab184b64-48ab-4417-71ce-08df57bfd5b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|11063799006|6133799003|261009223027099003|18002099003|261026121527099003|56012099006|10067099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 7HWlsgwgKcqW5QIrlUjXS3Le1GjsSzRsemSQhMVcthhyb5u+fzUkdjaiMP/c0Z1fB1EueU7Z4yIU+KAgCb6/dHUYoHXD7uf9MBQn1Pd06OyrhF4kjpRSnzTUUrqxLMQeoclVzybtubwGcGByO/FH4p2iRyQUi7M5w7mjGQuHdvq1JATXL2zMCV3+8QDGGn4K3lzvlFfD9OU53tr4V+ak3Y1DNKdRZqb3QwamNgfSyoePRfJNb6/fqVoUhdyhE1CXWCP4QoRv/3mAvcIUASJwWygNE7o5N/UpnKQETMIu8vzm+r8f2es8ypZk39uOxkFZPMWb5BfUyV1kUoi+74opQcLuPpbqhIkKvOXI6YeZxCr53QBBldI5SCnTdgVZXfbx8p2t0DdsdZf4EqBf44PJfVPG84RQ2jb+N1hhPPVMFvqcaNs+xhdFSUEtY5/7utKc6OKTMs3Y0wahbjFbYXmaPWZLY7ZrqlPVvfuMXov5djrnmIdX21QCaB8oGRl4nXM2UQPjtUNtfrPKGbeMtF+7ij7PSiZF8V/XKkVVatmSNsJir/EShjHHzfQDpBa8BsMlgMicHsDoeRVB5cq0qor1RCO50gg7JpKzfJKiCBdHQznT/hmiSwjP7JhkXVbQ0bNTNp6xFXeDj5JlXvfYgodMA+v0kjSTTc8twKQ4zW/3w5o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(261026121527099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVFhU3pPNXRWRlRsWW9UbStuWHgrc240Z2Q2Y0RaSVpkM0hRQ0ZaT1plUzQ1?=
 =?utf-8?B?bXp3VGNmVXhjVG41blB3b3VFeVoxdFdMOGQ1dml3VUc4Y0pISW1hR3F2UUM0?=
 =?utf-8?B?cHpDNnUrd3Q0SHgwc2J6NWZWak9qNEtxdGVhMFhpVnAxMDIrcmZCcGdaSUFn?=
 =?utf-8?B?QjRncHNjQmNnclg2ZzArUFhwVVkySDh0UUdSZWJiMUxSdm4rc0VQM1hieDRZ?=
 =?utf-8?B?TXk4RXpBTCtpRW94ek41eWk4d3B4bDlGRW5rSWNGbmF0aEwwMjRFZFZoNUdw?=
 =?utf-8?B?aHpxcThIYUZpTFVydVMvV2tLcGl0U3RTVGttM0liRE0wTFRTUDhiTUNrWnBY?=
 =?utf-8?B?aEtvWHlZZWduaW0wNkZ0RzR0ZmpxY3RwbmNlZHV3cFNWVlhUSktNQTEvaThj?=
 =?utf-8?B?WGNCSVp4OFVWYW50Wkt1VmNJdjNYL01LS0hJR3gyQ0hqRjRIQjVnSDlwaEdW?=
 =?utf-8?B?WnJDUVBDcE5EdDg4VTRMSEpkY2pROU1yNWxRdkNJODg2bk16TVdXa093Tk1E?=
 =?utf-8?B?WFZhOEJXclh3TmZMK051NmdiTFNaYXQrSDl1YzAvTDRlbWRhMm5UNkpnVSs4?=
 =?utf-8?B?OVBnRU5ZSHV3bUJ6WGh0ZWIrWERUVmRma3ZPeks3UTJUejVQWWdNbVc1Y2RM?=
 =?utf-8?B?Uk94NzVLSzBmY203YXhoMjlxd1Z4S01FSEw5YVZnLzQzMUorWWViMWt1S3hD?=
 =?utf-8?B?Q0tOTDdTTjdpcTdLc2FhSFNnOUZFRm1aeHovOUp3T2h6eTZJdERBVlhpeHpI?=
 =?utf-8?B?QmtmL3gzZitrTGFwdGxIeWl0Q0M4c0JpVlBvNzlxWFVvZktwa0s3eUFwYU5L?=
 =?utf-8?B?YnNSeUJrTzVEUXVkTlFQOFk5czRRNXhReWNhK2FYekRDK2NRWW5VVE5lSXMx?=
 =?utf-8?B?ZUhNd0RMdzRNRnE3UkhDMzZHQW0rYjBNNjJoWnplVElJMzcrdFZma2RUV2Ry?=
 =?utf-8?B?U3V1V0RlYzNoVlIvMjY0cnRwUmE0MnlyNEtLbVJTN2NOcU1PVDgwdi9kVllH?=
 =?utf-8?B?VjMyWk9TRWptc3MvaEVlY3R3alc3ZDdpWm1sRWs3djVyUWtlUjVET1FBdlNr?=
 =?utf-8?B?aGEwYXMrZHF5SG5qYmhkWkFZdkpicm1jWWxXelBlelo3MjgzZTlDWXRSZGxp?=
 =?utf-8?B?bVJndGJMNUg2bmJORkZ0MUo5V2huWWYrQ284bzJUelJVVjJEQUtOVWhhdGxY?=
 =?utf-8?B?MmJnWkxrRlp4NW5DNGMvZm9Nb3RMWXhZdmNqOEIxeE1RNFlVZWpveFNuT2FO?=
 =?utf-8?B?b1ptN3RjUExXVlNJT3gwOEVYK2xxdlJIeGdvdkNqRXQrME9Yc3ZZWGtmdFFk?=
 =?utf-8?B?UVQzaHBiOVBrbktMeXpLRXBmRm42K2IrVGdiZEt3Tk9hT3JmQmc2NFllM0Jm?=
 =?utf-8?B?RDNHTlBpWjFicDVXNFpWcGV6VXFWR1EvT3BoUVpuMWhkZnA1ZXA2MExGYm0x?=
 =?utf-8?B?TWNiN3BVM3pIK01MMDgrMHRHdGJMeFkrNERETndaNGZRSnY1VVljZkZRR1lj?=
 =?utf-8?B?Sk9EOTA3RWpjWlhGZlNBRlZqcnhnaWVlTDdSQXF6WVdzZWo4VG9LWm1YVFdW?=
 =?utf-8?B?WHVSa2kxMDFUMVA0TmFEcndpVUN2THRMVEFxREZESWg4UW9zVm5lNHBMUHhi?=
 =?utf-8?B?RitkeE1jRFV4eHdRY1BEaTV2cjFjVnk0QmxTb0VwZUYvbUJJMFVwNjZXRW83?=
 =?utf-8?B?c3BpSXJ4YmlFWVVneW1nek9YdGpBLzRDSHlTWkwvbHh3M2VDaVBEbVNEV3Zy?=
 =?utf-8?B?MUtxZzZkOHVubnVlS2RSWnM2S1Q2bnRBNzVSd0c4L1RtdVVxdDJMNDF1d2xM?=
 =?utf-8?B?cUNVUVlsT2FtZXN5MVNpS2NPd05zcVRpdkVtaDg3NTc4bEtPcDM1Wk9nM0NG?=
 =?utf-8?B?VGd0RXBnZG96YnNnektXNVhtdWlwR3pGV1dKMGlBM0tFVzlST0ErMkVzK2lp?=
 =?utf-8?B?YjREeHY1NXZKYjZ1Q1lOWXpTVkFkd1VJaEVXM0Y2ZjNlbGpicjRlZzBEK1ZZ?=
 =?utf-8?B?N1ZLdk0wQmp5K1pwNzJTTndWcUhTTml5bzkvYjRLV3REc1phUythT08yZi9x?=
 =?utf-8?B?V2VnSnVsZ3JML244QU5rdGhUZHZDVXp0OGRRY2htdkNhNXBoelFPTVg1VVJq?=
 =?utf-8?B?bWZyWG5PWkN0cXhabTI1N29BM1UraXZ0YWRMSmd2dDFibW5VNVlWbmlEWFdN?=
 =?utf-8?B?NVpCRFVxa3RhSzJwVDh4dDRhOTAwMDNCbGg5T0MzMittalRYYUxGeCtYem9p?=
 =?utf-8?B?dktUTU5FRTFtWWxGZ00zSkcyUEg3ZzJPSzNhZTcwOUpYV01zZVRDdmtsUlVu?=
 =?utf-8?B?VXRuRnNWZjdYSUF1UHR3TU9URTUvdC95QzE1SWV1TkE4TlpkRmhDZz09?=
X-Exchange-RoutingPolicyChecked: JUIpF77PokOicR7YAGabPt1wuaGfsZX5uIyx9pcI/cWpdo1UzTQLQeHGHhMFtBKq2o0m9kon8siy++uR+iAN0y6B7a58ldMwDcWwPR/0CKW+5dbXQ6YrpmuRs1Laxv4iIGawikTWsKNXVVtSHo6PDv6IPmtboQZkRrWQ2sRhtXuWuixaSWIjHuSn++L8RkY7//8vGbcFZgvmKgNDfOeV9I0wiW7Ib/PGXmLO3XLwpRNLmwrlKeTI9WW+asokh3FgEvqlWUL97Y/ovy6bvpjMGmCBfe6pxIWFYQFzYyBsDY0d9dJ3APV1h4iYe1EgVuePTf0uWl7vvB7vs1+a4j4Pdw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ab184b64-48ab-4417-71ce-08df57bfd5b2
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:49:14.7238 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eieuTDokFHjgwPdfODz3XCmXZIfgHmczK7qxuvrixZi5qNkTFALi6dSK0cH5KDPJXqJ0VoisGohAnwfplfO97g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6995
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small follow-ups to the drm-ras retired pages:

 - Show the retired page addresses in hex, as addresses usually are.
   ynl needs "tools: ynl: apply display-hint to uint and sint", sent to
   netdev, to show it.
 - Clarify that a retired page is a page that has been offlined for good.

Thanks,
Rodrigo.

Rodrigo Vivi (2):
  drm/ras: Show retired page addresses in hex
  drm/ras: Clarify that retired pages are offlined pages

 Documentation/gpu/drm-ras.rst            | 7 ++++---
 Documentation/netlink/specs/drm_ras.yaml | 1 +
 2 files changed, 5 insertions(+), 3 deletions(-)

-- 
2.56.0

