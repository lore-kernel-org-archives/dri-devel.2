Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F7F606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JBpY5x7M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4841E10EC43;
	Tue, 29 Dec 2026 22:28:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D5F910F946;
 Tue, 29 Dec 2026 22:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798583320; x=1830119320;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=a4QADMgu0MtYhxNyUJ7LKmBr6Kn90Osln0IPumaQF4M=;
 b=JBpY5x7MshTLs112eCNrs1rTGNGB5qB02PbXNFI/DPQ13K0eFkWPh+p6
 UQaUhCYI3UhuKWA1gmG0dTAWoJtkvLekvjBGyRbddS/l59/nzUr5iqdWt
 7WHB++80sWFpg5G2KXpE5zS+LbmAFb7EFAUbb7iFaSokR+i5btr8p3NJ+
 4GoYMOdwaZTZqiRldPGws5lUMRgpSd4YDovzOecaxgETZPjU/6hw4Vudd
 jotbq06cJkxK9gYVIJy2mwpGNFTC2TR5D1DNy2nzhh2c1fYQEgDAYoX4d
 Aqbsw8J7i/ToTDpYcvtKGUOdjG/hXP/lQtu1HwUwy8lAsfc4t6oO05SUx Q==;
X-CSE-ConnectionGUID: hqqupvVBQVe5isnjQV+qcg==
X-CSE-MsgGUID: 97EUkw8HRYa7iwZ4ZEQiXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7387139"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7387139"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 14:28:38 -0800
X-CSE-ConnectionGUID: 9bY5+EEZROCJ4/FcO8/iRA==
X-CSE-MsgGUID: XPS7uRR1QgGYStcOH5GWSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="17728838"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 14:28:38 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 14:28:36 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 14:28:36 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.71) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 14:28:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NlxNDmFeExiYaO+MtSHaJ4ww996ZOt1/adbvJCpb4pkKBh66NtzOY2xZR3TdTzPeNDYt4n3uGaDXlC64jWH+v3BMwjRKRo/tM0A3iWoVTvdzn2KSBrPs99SeO53V1NvCLinvm6/IGQB4B94UITVwaP66qaaCkSZbj4ZsybNJvANAjbK8A06J5KYPUIkpasE3RMnsmUL48TtnhFT2JyriXmkO943Le9LVQR+lo5IPBK1F6OkMq8+WPs3EIWK6nV9hjsE68MqJjtcrqU2gXm/28wpybYeqOW6re2CIJS1muuzYCPUsq1lncsljpH8sFSNTVT2CtH8iMNr7DESZWWKb/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a4QADMgu0MtYhxNyUJ7LKmBr6Kn90Osln0IPumaQF4M=;
 b=gns55QOt+LCSUz8uGalY8Ir+Y6bD6623iWoYX9GceZcQBLqpXNteUPJHE4DG/x9oSUQBps3Imk0BTgqcqNCQ8tVvNhdJ/2cDn3iZB8fJKAvZaByfDb14UPSxVGMv4gdT06S7P5geJfYAQ1A1YlEUPUUNj480icu8zePqEOyHsmzIQY9cuVBlKtvsPbeZalNDnjJTdlpvR0rWlqp5ao/E6zSQcmOE6WzUphCVbLRup3UIUS6eCyphmT41SY5S82XH2sB23eGG/m0lJCz2Uq4RfNiPyF4V30h5jsCiG6WWuypJLzUnRPPRbhoZxLGh1StaKOOY+UVW59ic4AUDrXRFFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by DS4PPFACFC9C99E.namprd11.prod.outlook.com (2603:10b6:f:fc02::47)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 22:28:32 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 22:28:32 +0000
Message-ID: <158d6d88-374d-4c04-874e-25a744d6d1d5@intel.com>
Date: Tue, 29 Dec 2026 14:28:31 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/pxp: Avoid PXP termination timeout during queue
 creation
To: Ziyu Zhang <ziyuzhang201@gmail.com>, Matthew Brost
 <matthew.brost@intel.com>, =?UTF-8?Q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, "John
 Harrison" <John.C.Harrison@Intel.com>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <baijiaju1990@gmail.com>
References: <20261229051805.47099-1-ziyuzhang201@gmail.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261229051805.47099-1-ziyuzhang201@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY1P220CA0013.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::17) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|DS4PPFACFC9C99E:EE_
X-MS-Office365-Filtering-Correlation-Id: fffde79b-d920-4c94-1e53-08df65fb1220
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026140227099003|261022075727099003|261026121527099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|261102124527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: +tVTFEVFeW7HO4DW/cTTCYESXemL/sst26txwwUb/QPSvJ+4vWf7kitc/wk6cLks+i14oEwy9zBoNajboMWhJ8OL233Dwyl2gRqr7N014rFCiMARFOy/FfxBotJyTt4Cq6URTMNmsPkIuwDL8o1eToQmLgkMwKlP1a2A6HZr1C4PN7avvy85FxVhy5ZnVXUtVUML1hsxLY6+qU/K5l5j9/m0XGvpXi38vBNbUbb5aPFwgbpLHYYbTGVw9A5vaBlmbI+rVKLXoEGEcX4Hqrox6mGokFzccFvkgPJcL856IFnCD2s3AWaqT/e4khvuhZT/TOLIK3xpyQPNM94+PsSabxuPZR+G3EYu9TWICACWad+TsVj+z2TbEZmT0eRePOl2TUFwPI98armGLGBOHmL9XitbDjE8Fkjfzl1uZ83MT6T+NDTgYkS4n+gwKSdPiHgVmILqT8CjIGwIOTyRJJT+9A0VUi599ek+RR1q25NVdQtZ+oZE65drR0HbPtC+tUyCaGxBGVX/byrwgCEPDPOCfb6tCiWUGKapb3lvHaaGWxyl9yxwxP81OvoWwFDEmE/tG+qH+iQR9TdYNvTdoXQFL/OSTKoGczWZID9p9ez+5O9DGrXUehRc8UM1xe9G33CjEY4dmPCApJH6N5P8AvcVUtl6r6+D2Ku7I+QPNIQxKzo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261102124527099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkE3NjZhbU5hZDJFdVhzaHROTWUxRHBEK0pqMzhRQThlS2NkR3h0SWp5VUVF?=
 =?utf-8?B?ZG4rZ1pzQW5wWklnUFVCbXVLVXh4bUdmUVc4eTIzWDkxb25mdVV6SHdFL2xB?=
 =?utf-8?B?Ti84dmV4Y1BiL0NMVmxCZGhBOEFmL3JMYVJNdllrYXpTV3lnZFZzSktDc1V1?=
 =?utf-8?B?Ynp2Y3J1WnVRa3VPSGdYWFpyRVV4cHRvKzkyL1JOSFNUNmNzM3dzTDgxWHhw?=
 =?utf-8?B?Z3c4ci95cDdRQkpCOWZneFNHWEx2VFZhb21SYklmSUk5UFc4WWgxQmNyU0Mz?=
 =?utf-8?B?NUxpWVRhUElhQW5SOVM5blVEQXJTcndZSENHcEd4NE1WMElmTlJoSHNTRS91?=
 =?utf-8?B?MkxUL0VMRC85NkhDaDNneUo3NThzUGxqaEFqdnV5Wm5PSFJvbXBTOWtvZHNC?=
 =?utf-8?B?QkpFYWgrZnJBL2dEclNhcEx6NXNIamVpblVnclIvYmVIRG1IakR4WXhtZXcv?=
 =?utf-8?B?cWlZd0lOMjhBTzZVYzVmbXhFdjBPa0ZiOUFGZEV4cHl2Rys0Zy9BZjAvOUd1?=
 =?utf-8?B?VjF1ZVFmdy9pMjZRUUFhMzN0amFsVEU5ckdIQTBsWXIwMVBUanBlempjdWNz?=
 =?utf-8?B?NkIzVGZDWmlvdHhVOW5aZGQraGttZFQ1a2Rkc0JxK0pDeEI0T0dHN05uK3Z5?=
 =?utf-8?B?SWhwSEl2WU9jZHhsT2lnNkR4bU9mSmpCOTBwZVFMajRJVG5yc3BMTzVvMGp1?=
 =?utf-8?B?d3djQnVzczZkT1RzczRvbGl2cTh1dUx2QmE0ZElFeXBKT3VYUXFGRlMwVWFx?=
 =?utf-8?B?WDRBaXV2TmxydWpHVUszNk1NcUk3N2hTRCtPOFRyeGNlZEYwSFZBSGJ3Qkx5?=
 =?utf-8?B?V2VTV3ZPaXRFMDZTL21JVk1SN0FYcFBsVjhTdDdzcDliZ1FjTE1qWStmSktw?=
 =?utf-8?B?SHN1MXQ5RnNZdWZLMlN3Q2NJMjdUT0lEOEpwQVFEVnV6NVZlNlh5VVB6SXRY?=
 =?utf-8?B?Vjg1VWZVdVMrM0RWMURqNkZDMVdBUkdzVTg4Um9hMWt2c1lMMS9zSWUwRWhP?=
 =?utf-8?B?Qm5lQzdSbFBWTFl3MWhidHJiNW5DRjhickQ1cXpwSnpJZmNlWmpjc0xPaGp5?=
 =?utf-8?B?Um1icVBURUFkQ3F5WnNtQ2sxU21LRGg3UGlRQ0hSZndZczNEQU5tYTIxQUJY?=
 =?utf-8?B?NDVHWUM0VDVCRlFFVWFPU0J0UjdGbk1GVWluRUZHcGFBdDNCcDhSNko3VG9R?=
 =?utf-8?B?bmM0d2hMTTJPSjB6bHRaOWJyelRrbzFOekl4aVRBM0JFdUVoeHEybWJ3Mmt0?=
 =?utf-8?B?NTkwQ3R1M0FCUVE3T0dTQW9CckFnY3pZeVd1eFlOdmJFT1k2T2cvUFRKS0U2?=
 =?utf-8?B?ZXVTNEtQYzBqWXpoZU95WjF5N1RBL3RvRUQvWXhRSjQyT3UwcVdXajdFTms5?=
 =?utf-8?B?LzMvQzJ3QW4rRTRnQ2RoRWo5WVB3Tkx5TE5UN3J4M0wxNG93eVVadFZ6djBn?=
 =?utf-8?B?RnhVZWRJT25IR1g4bUtCdDQ0NDN3a2plVjBZU3dKS0UvWXMrUDlqSkdtbWh3?=
 =?utf-8?B?NS9pV3ZTYitodFQyaEV4RGQxMFovS2k2d1dHNDRkU3FNYlZGMFl4bWhuV3lR?=
 =?utf-8?B?eUs2RjZkQjVjY3hZVmFhTnFiK0tYUGllNmJlUUV6THhXZzZaT3FxRzU4NWJi?=
 =?utf-8?B?eTZRSXdzUHZqZkgyWWNEYkFnVDVCeHFaV3NOZk1xaXJpMWdxZE9PejA4aDV4?=
 =?utf-8?B?RFdwNjRKNUk0cWtJZktXcVFlRXVwOTFBVXZ2M25Ua0VtMThxWEtLU1Z2Zk9O?=
 =?utf-8?B?ME11eXVxc1RqZ29vTDZXbHoxYlhqYnZMZnpSZURMbWF6dzVKWGhqMFV6amhS?=
 =?utf-8?B?SEIrWU5rZEorYkdieVM3OGZuRkRhbWZMb200UysxWFFWYk5wN1cwQ2ZIT0po?=
 =?utf-8?B?NUZCY3Q3czc4Z2MyaWNGanBGNHU5ZXc3aDFOcnlGK0RndXVBRldydklyUFo5?=
 =?utf-8?B?SG5kWXU2eEF3S2dtR05vcUp2TnhYUkprYWplTjQrS1lQNzdMMk9NQXBLZ1lT?=
 =?utf-8?B?eGpOMHdlZXhYRC9PVWhvZlRjYkhHRzVRelZhY3pWRWJyaHgzZThkYnF1MVJR?=
 =?utf-8?B?a0Z1UEl0WGh1dUZmMXhscDRLVm5UdTZiSG95clJXUm5hbTV5NFhBb3FSS3Ay?=
 =?utf-8?B?MW5NRzAyVkVqb2w2YjhtSC9CK2l2QXd5VTF5bXU1aUdOZnhoUHNyREl2L0xv?=
 =?utf-8?B?TmJFM2dBRmZNdXJMM2o1SjhZVjBNcDBEY0VWL1lNZHF5Y2toNDljNGFVcDFD?=
 =?utf-8?B?QUs1VUU1WkplaENBbDk4NEwvR3NFT2Q3bklndjduMUFFTzBqUVRhVDNlb0pC?=
 =?utf-8?B?WGNaZC9ObTNJZ0hoS3Q2RFhqaGNPTUtTM0NCVjBPOTRaTGswZVEwVHVjcExQ?=
 =?utf-8?Q?5pq+4pybGhM1JFOM=3D?=
X-Exchange-RoutingPolicyChecked: XLEPeItfsSmXQRj9dBydr2EmbxYEtwTAGRVhnnRsipfsy6dC6HkY64YeNJIgAUWrQ8sL/rzBq+5WhxhPavO/57InL9awxt/ORHpS1ELwTY8/BZTy6YjSyuvU/EkLJ5ED5IcLQtZ6BB3lpieNZmnbIknMxks1HzqMkI7dr61Mn5f9mvbsE+qFteJZqJJXG4SFSwvuNE6K1SLjg7M0hx7x0mvMRwUN/qlUik2Zex/ZHw+GmUUQsq4IOOW01tRNGByuz1HPIQte6uTD/GyIYBkspMn27GZLvA23kDeQ6EmxcGgp7VUiJxCPu0awDh9g7Dh6W366Y/+qlKr9UxkEckvwxw==
X-MS-Exchange-CrossTenant-Network-Message-Id: fffde79b-d920-4c94-1e53-08df65fb1220
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 22:28:32.6328 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pCEBPPT0hDaQKG+0/OrudMeoFnizIsEgAzmkMelJRrl35Xt/7oTVw3B2uV8MloaZFlcKlWYfs6vkmbqh0tmWQ7nL5krqdVJpt6hqmI8TLbU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFACFC9C99E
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/2026 9:18 PM, Ziyu Zhang wrote:
> xe_exec_queue_create_ioctl() holds vm->lock for reading across
> xe_exec_queue_create(), which calls xe_pxp_exec_queue_add() ->
> pxp_start() and waits up to 500 ms for pxp->termination. Concurrently,
> pxp_events_work() reinitializes pxp->termination and calls
> pxp_invalidate_queues() before pxp_terminate_hw(). Killing a
> preempt-fence compute queue takes vm->lock for writing, stalling the
> ordered pxp->events.wq until the 500 ms timeout expires:

Having a preempt-fence compute queue being PXP-enabled is not a 
supported scenario, so IMO the bug is that we're not blocking that at 
the API level. Not sure though if adding a block now would be considered 
an API break, so we need a maintainer ack to go that way.

Daniele

>
>    xe_exec_queue_create_ioctl       pxp_events_work
>    --------------------------       ---------------
>    down_read(&vm->lock)
>    xe_exec_queue_create()
>      xe_pxp_exec_queue_add()
>        wait_for_completion_timeout(
>            &pxp->termination)
>                                     pxp_prep_for_termination()
>                                     pxp_invalidate_queues()
>                                       xe_exec_queue_kill(q)
>                                         down_write(&vm->lock) /* blocks */
>                                     pxp_terminate_hw()        /* never */
>
> Move xe_pxp_exec_queue_add() out of xe_exec_queue_create() into
> xe_exec_queue_create_ioctl() right after releasing vm->lock (for both
> VM_BIND and regular queues, since VM_BIND extensions do not reject
> DRM_XE_EXEC_QUEUE_SET_PROPERTY_PXP_TYPE). On failure, jumping to
> put_exec_queue drops the queue via xe_exec_queue_destroy(), which
> handles the published LRC BO back-pointers and safely removes an
> unlinked q->pxp.link.
>
> Fixes: f8caa80154c4 ("drm/xe/pxp: Add PXP queue tracking and session start")
> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
> ---
>   drivers/gpu/drm/xe/xe_exec_queue.c | 31 +++++++++++++++---------------
>   1 file changed, 16 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
> index b1a8ef66ea47..c0ae69ee94dc 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> @@ -536,19 +536,10 @@ struct xe_exec_queue *xe_exec_queue_create(struct xe_device *xe, struct xe_vm *v
>   		goto err_post_alloc;
>   
>   	/*
> -	 * We can only add the queue to the PXP list after the init is complete,
> -	 * because the PXP termination can call exec_queue_kill and that will
> -	 * go bad if the queue is only half-initialized. This means that we
> -	 * can't do it when we handle the PXP extension in __xe_exec_queue_alloc
> -	 * and we need to do it here instead.
> -	 */
> -	if (xe_exec_queue_uses_pxp(q)) {
> -		err = xe_pxp_exec_queue_add(xe->pxp, q);
> -		if (err)
> -			goto err_post_init;
> -	}
> -
> -	/*
> +	 * Registering a PXP queue can wait on PXP termination, whose worker
> +	 * kills queues and takes vm->lock, so the caller registers it after
> +	 * releasing vm->lock.
> +	 *
>   	 * Publish the LRC BO back-pointers last: past this point the queue can
>   	 * only be destroyed through xe_exec_queue_destroy(), so a concurrent
>   	 * reader that takes a reference via bo->q cannot race with the
> @@ -558,8 +549,6 @@ struct xe_exec_queue *xe_exec_queue_create(struct xe_device *xe, struct xe_vm *v
>   
>   	return q;
>   
> -err_post_init:
> -	__xe_exec_queue_fini(q);
>   err_post_alloc:
>   	__xe_exec_queue_free(q);
>   	return ERR_PTR(err);
> @@ -1436,6 +1425,12 @@ int xe_exec_queue_create_ioctl(struct drm_device *dev, void *data,
>   			err = PTR_ERR(q);
>   			return err;
>   		}
> +
> +		if (xe_exec_queue_uses_pxp(q)) {
> +			err = xe_pxp_exec_queue_add(xe->pxp, q);
> +			if (err)
> +				goto put_exec_queue;
> +		}
>   	} else {
>   		logical_mask = calc_validate_logical_mask(xe, eci,
>   							  args->width,
> @@ -1483,6 +1478,12 @@ int xe_exec_queue_create_ioctl(struct drm_device *dev, void *data,
>   		if (IS_ERR(q))
>   			return PTR_ERR(q);
>   
> +		if (xe_exec_queue_uses_pxp(q)) {
> +			err = xe_pxp_exec_queue_add(xe->pxp, q);
> +			if (err)
> +				goto put_exec_queue;
> +		}
> +
>   		if (xe_exec_queue_is_multi_queue_secondary(q)) {
>   			err = xe_exec_queue_group_add(xe, q);
>   			if (XE_IOCTL_DBG(xe, err))

