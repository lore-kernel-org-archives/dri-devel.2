Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92A6606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B+Zcsn45
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5812010E329;
	Fri, 11 Dec 2026 10:33:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5831F10E79B;
 Fri, 11 Dec 2026 10:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796985204; x=1828521204;
 h=content-transfer-encoding:date:message-id:cc:subject:
 from:to:references:in-reply-to:mime-version;
 bh=BycYk27tX494ayQGcxvJYu86r2zrxysNzs8fEVUuZQk=;
 b=B+Zcsn45ciyvRig2wvtzM3HGOjZyMKR/RhVhIKiIx/irz7tNu59JDr9J
 b+/D7fC7/ZlFfrBn30CcOmdbpTxDtM097vpW1tmX9pTDdDFjFBRslVk7x
 ouMnOW22e8uKjDsbfr0sOMVHtmkG88hr7yP1IQE+gbt8X3/W3hRWJuoqT
 JPsyBTp7pdbrSF6xZcB3XGfwr3I6LjQBLMP6O80j+RyRQGme+mTiiDiWm
 ixBoof3TyL6bTsIRZoDluxiNOZSRP8CSZ++cOsYjWnjLY6IQKAOgIDFdI
 /lvIFBb2fxoxcUGeQW2xXWsd2a7MRPQ3hCqwECS0R/YcifsCMHrvJ87rJ g==;
X-CSE-ConnectionGUID: UIXYr7jJS7yBMzcAfGhLGw==
X-CSE-MsgGUID: 4AYRVX/pT06pWlmzYtuJBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5883741"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5883741"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:33:24 -0800
X-CSE-ConnectionGUID: q9FVHMVuTi6cLFckGLTUiw==
X-CSE-MsgGUID: HgaS1QJ0Sb6RCGDoxftSNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16381957"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:33:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 02:33:21 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 02:33:21 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 02:33:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XoyDOEgF33rMlpc8gklNhXzpy2kfLanUOzC4MEhFnkUeb9dE6DtI+16AgXFFSXwl0bx53rMLpB2XOU2WYSsfn6UQl5XR0TMl0Y7Gw2gGAXrPv8p7iQKTGu9l4o0F+0vbbSMkv5oq1LKWZd0AQ8o6MO07iQomGFsY1hQ5tRVUohce6QWdb+zu5aSCv4XKqoIHWxUd7p/q6UZKIbRm9PXbZFifPU5MwLkFF5r0zvg518yB7u7mAHm5UV4XD60Av/Bg2FW4oJaInujCDf7erlKw8Tj2/9HVqybQSYJCOHXHiG6yGm6k1Ahsf1XIqKW+2v0DxfZHJe/UQKJKoCCXIxUMwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BycYk27tX494ayQGcxvJYu86r2zrxysNzs8fEVUuZQk=;
 b=ZtCKkerOKslWiEw+20wC11QDVtdcpzde4Xg2liBshDiTKqAfnOplyu/69nLYYsYr+d/cm4/hkBCcbG75hToiOGUM6nIdsaeWw3v5bBjcnbZU+5RA6z1A46T3r7mCDOQFItqydLxCFGjpxO6ntn5pfWJN7BVp9HZOyeN10v3rLi3rmzcCyJNmraQdiD8dzp2Cm7u71QHmoY8+ux0Jo51KSWZDbpRuXOj72UL5l3OnciSWIXNDrDCsQ2xNxuPjIGhmjQVCSQVU24JbiHOLwSc/IZThRdoaFtzkkVx18dnKtQxgPIcHR8Si8abd4DIoDeLiabxdVIrKJXLTmGfCeLHAZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MN7PR11MB765673.namprd11.prod.outlook.com (2603:10b6:208:5f2::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 10:33:14 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%4]) with mapi id 15.21.0688.015; Fri, 11 Dec 2026
 10:33:14 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 11:33:28 +0100
Message-Id: <DNHU3C3IJKGP.3PH42VHFPYVXA@intel.com>
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, David Airlie
 <airlied@gmail.com>, Krzysztof Karas <krzysztof.karas@intel.com>, "Sebastian
 Brzezinka" <sebastian.brzezinka@intel.com>, Janusz Krzysztofik
 <janusz.krzysztofik@linux.intel.com>, Andi Shyti
 <andi.shyti@linux.intel.com>, Krzysztof Niemiec <krzysztof.niemiec@intel.com>
Subject: Re: [PATCH v4 2/2] drm/i915: Remove drm_dev_unregister() from the
 error path during i915_driver_register()
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Krzysztof Niemiec <krzysztof.niemiec@intel.com>,
 <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>
X-Mailer: aerc 0.22.1
References: <20261104230555.71107-1-krzysztof.niemiec@intel.com>
 <20261104230555.71107-3-krzysztof.niemiec@intel.com>
In-Reply-To: <20261104230555.71107-3-krzysztof.niemiec@intel.com>
X-ClientProxiedBy: WA0P291CA0005.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::13) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|MN7PR11MB765673:EE_
X-MS-Office365-Filtering-Correlation-Id: 94f1b25f-c431-4cfb-71b6-08df57722977
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|10067099003|56012099006|261009223027099003|4143699003|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: mCLoCRovX9WLN6IY43AyQPWrpYQzCDRuOJUCt0jSWyuEo9PabyfrSr+IXNi4AEZsT3tDP5gTs9S3l5tUwskxAr5HybfvnBfYaUmE5+FBZ+zDK5Rp0Bkbsk6dHH2PW8GAVw1zR0PO4lUdRxfFPjldDPRYxIdNq0hZugbyG2zzQkzONK/fk4gfRgValkObbdFBBpLor47bhbT9cSuYBr95T3NxJ3ZgHhE982JjbUmgL3yrmt6HERp3r7/BqS53SpkozQ+6L5AtnLpJ43fTbwaF1bkxffpup35wszIuhvrQkprpGmhvB9dKWRcms3zsS92Cxjw6Ohltb9KOqAYORnvm/iuuccUYcFQ/ebTI4pPzPXX6NQ4l44wCKq+7UFVXub31Z2elT1Mmy28a16BEwjmGqgq7xu0C/ESSMwOAIRMgMEVw5O6WzkJvjWD9lb/si/zWGsYAvsX+3kS4dMgvpw8UKZKGd+Dl3Jw0cYcDWNS19tEtPvQcpxBPeEAw42tmwQ99iqiM1fUaYLhkXL3O/IoipgyZkMEASAH1M+vcVWW8yDe/+wF5PSEKX4Aarmx5wjQhhWYCbtlll23J3mNTT8uoXWcMiFA8P8gctPViu35tv0xVDByJQgeNCxRNG5Zh3VR+8mb1XER3Og3Sz/Tftg84VNd6Vyb7xwvGqkVr3xwisLc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(10067099003)(56012099006)(261009223027099003)(4143699003)(11063799006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RzF4MEFtT3haekxHaWZXTVBwdUQwMXI3cUVhQVNRWlNkano1YUc5Nk5BcjJM?=
 =?utf-8?B?SUtEWkdXV0trRGxrWTgrcWk3a0JSNCtnb0RYc1laRExsM21PRUJtd3BNUkVk?=
 =?utf-8?B?YlU1UnpYRDdSY2NkSXBnbnBvR2tGdWhLOXRqK3YrUG5UZjMvcnN0TjNXOWJI?=
 =?utf-8?B?ZW1XYlNObHlvejB2NC9wc3ZBWjBXR0VydVRMbGFDK1VLNTdCU0J0WFFFWjVY?=
 =?utf-8?B?Y09MeXhNS1IvcmtzU0Q0WFp2cXlmdmxNaHk3N1RGbEdsa3pSS2wwMC9LRHpK?=
 =?utf-8?B?c3g3cEs4Wkg3Z1ZpdGkwUExtN2FaYmttS1dRY3p5UXBIZ0FpL3YyM3lwVVdi?=
 =?utf-8?B?dWZRNUJBVlBWZVhXK3FpTnQ0YlJBWXBoU3RoKzF0SzMyQWZwQUd2T0I3T3cr?=
 =?utf-8?B?QU42bm9sVUtKeE1zaVZUS1ZCTWhhRHhKNXZZQ0FHMS9tanFQdGxmNGdQNDdR?=
 =?utf-8?B?cnhSbUpPRHNwK0tFMitRNW9YMW1LYTYwdGd5R1JHOVg5MW80N3dvOE5RR0Va?=
 =?utf-8?B?YndselFnRFhoWHZxbFlpSks4b21LN1NwMG96WTI5aEMyTk5OM0JqM3ZwTHMr?=
 =?utf-8?B?aHhWVzRXL0VaVkNhU2VoUVU0cEFPZDk5UWx2Wkh2SmdtNXUzT2MvVTZ5NldG?=
 =?utf-8?B?M0JHU2Jjd21hb2ZBQktIVm5vSS9iOWRUZ3JyaVpQZjEwOFY3WEpHM2s3NVNI?=
 =?utf-8?B?NFZwQVErK1pGOEJNdzBCQnBMV2k5Nzk5bVVjSnVROWMwT2hHWFZKdUY3WHdV?=
 =?utf-8?B?cy83TU9ONmlnMjFrQndManF0cC9oQ29pYnQxZTBMVzF0TlUvMVY4cGwzYUxy?=
 =?utf-8?B?bmpoMys4WXA2eTVuVXlOcENhWXFxRnI0S1YrcTR6TDFBY1dIV1FWcFlPeGcx?=
 =?utf-8?B?S1Q0NmlRTFB1Tnp3WG5ESmltU01oUWo1TmxSbnNZT0d6KzlJRE5kQlBPNldz?=
 =?utf-8?B?bHhoUWVlUjNndmNla0ROTFZjeVdWZ0V0MVhnaWR4WWlXbnNWYWN6aWoyOWN2?=
 =?utf-8?B?cmNFbC9UL1RaNTBxWDNSczZpSVIwK0J4Q1RRejJyUkpIRGpPQ1ZRYzJFVWc5?=
 =?utf-8?B?eWZNV0xCUEpzSnZOMXJYdGJVMGVaNTgvWVQrNEt1ZnAyMG96ZEhOd0JqOCtj?=
 =?utf-8?B?VXlraTBlNytNb3NWSFBvR0NFZitpVElxeWxiNm5GSmNuaVIyeXlyU0dHbkM5?=
 =?utf-8?B?L1YvY2ZwSkNTTjVTVVNiRERHbmFaNlZhNFZHL3MyRDVicnRrdU5OdndyUnRu?=
 =?utf-8?B?SkpRdXVxUi9hOU9SREZXeEVqYm9QT3VVYTFqVTBUTzZUVmFQSEZyNm5Eelow?=
 =?utf-8?B?OXNQcDRoN29RUDhJd1FqanBaWVJtVFhnd2ExNHdyMlNwN2dIanJxRTJWYmlx?=
 =?utf-8?B?ZDFrRG1nMUwvcUxKRWNmQmd6ekxuVmF2eS9kYk9ZcmdtTHo3aEZkOU9XbEk5?=
 =?utf-8?B?ak5vR2Njb3YyTndqVHlubXVDUUprOUZCekZBaC9qcWtzNUE3MEpFVUE2aWR5?=
 =?utf-8?B?R3JNM1IvMkpNcTBWTFhKUjNjOU1mdUFZeDVtaU1NS1R4NjNqNDFNZEl0ZWor?=
 =?utf-8?B?Y1l3YlRQVkJ2MUhhQWp3YkdBSlJ1NHdLY1pSV0lEQnErZlpndFlQM0V6YkZ4?=
 =?utf-8?B?UDF2ZVJwRjQzclhmUUtTYlNtckpFamQyWXcraldERy9KR29jNFZ5cUU1SnNV?=
 =?utf-8?B?dzdJeVRTd1FSdHVmV09OQ0dERkNrdW9DRXgwN3V2ZVg0eitvQnU5Ylh5TjMr?=
 =?utf-8?B?ekNrL0JwNlRLdWJKcXNodTV1S0dkektjdWRDNXZUc09Nd2ppaTh5cjdRMWxY?=
 =?utf-8?B?cjNKSUhzM3hBWWNNWTBHQXMwMVVIY0c0V1p5MkJ5aVZNbGNPOFZnRHAwaERR?=
 =?utf-8?B?Mm92YkpqbGJYcXIyMnFyZWQvc3V6cUVCQUxiYk5BUERmallGMGxzb2NvbE5V?=
 =?utf-8?B?OE1wVStobUpyeUFsUmxPa1VpUUc5VXhRbzJ0ek5ueGprVGJQaklsNHNueGE3?=
 =?utf-8?B?cWhBZEdLKzc3RGM2SngyWVVHQkJhRGx6eERLczVmNjducXlwelhuUFJrR05G?=
 =?utf-8?B?ZnhMcTNEK2NLeW1FODV4UjVwcG4zcW1jWWNZZ2NkaGIzb1FpTmRmMVRadEt2?=
 =?utf-8?B?M01YQk80YlJLWnkwLy9YMnBrdmVOZlVYRjdjdUErWTEyL1hNSmFzOVluTTE1?=
 =?utf-8?B?L2JEUW9HR09VREFJL2l6ZnVaRVRseVU0a0FjQWcrZ0VPVUxSZ3R6ZTB5ZitG?=
 =?utf-8?B?VVNqWWpSZGRVWmxKVDRwZTlEWWlLa1E5RmwzR1oyK0tzS3JjbnFSZXZ6aG52?=
 =?utf-8?B?RWxENTFwNDkwZTRJMEl1dE5VSmVIRGlQeVluME03eXhDMU9adytSM3Zyd1dO?=
 =?utf-8?Q?7Is/+WdXMx61PEdw=3D?=
X-Exchange-RoutingPolicyChecked: iHzDjDhjfyfVbV7DK/FO6/J1BRiJ8pwGJfdTNaTwe/5F/PZ1BlNOrlltqegWWYTz/JYYCarodUHno3W3qIjADUKgff5w9uYENnEW3+NXReX/z0ctm24Fm+o0oPWN00h1mEw8b+V3xrWDSCuqFG9w5h4xbqEd6s0y2vQ8IpjnML1eFmJiHiHq2WP/8NNalA4LV7PFNZYDsO0L69RmOM0ivUpefMU1/bqVAzx7CpdjLy4MJPR5opkcGwXMTmWSc7Q+YTNkE675BAcWZOOte6p/st0oDiuWc+6Q5LTagfFxu1r2AwD7vrShyHQPMOR2oW5ImSNOB59pptfapa7xdXoA/g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 94f1b25f-c431-4cfb-71b6-08df57722977
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:33:14.4444 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +ew0vC3GTXgzHkO65m6UfX/RJlFx5CTQZW+H4yt+VjwHGh318Gil+VnTo+xjcKtFcKwoequx+p5XcQfSa4nglI5ETgLM0D3sGOtsfHfo0ZU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB765673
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu Nov 5, 2026 at 12:05 AM CET, Krzysztof Niemiec wrote:
> During driver probe, in i915_driver_register(), if drm_dev_register()
> fails, the code enters into an error path. In it, a call to
> drm_dev_unregister() is made as part of cleanup in case drm_dev_register(=
)
> returns an error. However, this is unnecessary, as in case of an error
> drm_dev_register() undoes its own setup in its own error path.
>
> Calling drm_dev_unregister() after a failed drm_dev_register() also
> generates a superfluous WARN_ON() from drm_client_sysrq_unregister().
> drm_client_sysrq_register() is only called in drm_dev_register() if
> there was no error in the latter. drm_dev_unregister() calls
> drm_client_sysrq_unregister() as it expects to be called after a successf=
ul
> drm_dev_register(), in which case the _sysrq_register() counterpart is
> called. However, if the call to drm_dev_register() failed,
> _sysrq_register() is never called; calling drm_dev_unregister() will
> cause _sysrq_unregister() to be called (unconditionally) with no
> corresponding _sysrq_register() call before it, which is caught in the
> aforementioned WARN_ON().
>
> Remove the redundant call to drm_dev_unregister() in case
> drm_dev_register() returns an error.
>
> Signed-off-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
> ---
Reviewed-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

--
BR
Seba
