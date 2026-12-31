Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3704E606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZN+hyvTZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F6E510F310;
	Thu, 31 Dec 2026 08:30:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DFEF10E0AC;
 Thu, 31 Dec 2026 08:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798705817; x=1830241817;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=QERjV53Sn5P1rr7ff2cl4fSpG6YJe3sOsO0UrqBf+zU=;
 b=ZN+hyvTZubVqe1F198joOMYYPhM0bVhaghkH0jGJ67P2ygpt9DLufGuL
 oluNXtVrFSSQ2uUAk6spkEs9SHN5Xbptf2oNWcdCy1NY15QHRCWnkLn4M
 I6xSGTnGo6eW+D4IQXF6JUONIEnnjUa/WBVhkeT/vp+w2cSmzQdW4cCR1
 ayQjKb+rfdP2cCllAw3L9K4Zcpf4C9ShDLwnJsgs3n3WrK3lG7REkNBgk
 ALfdFxXaYPJ+gyKaVRdP9FqBTCujunqpf6NAGgfpgh/y4idwuEg5JI8bQ
 vKmTo8QlYuahXXd+7M4AvTIWgTJAtzmT869uZpYuVT3FwzMS1U02Mkbia g==;
X-CSE-ConnectionGUID: BI/G4MV6RAqSzmysgtxNug==
X-CSE-MsgGUID: urCpyTg5ThmwmSwp9ZFZMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7616915"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7616915"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 00:30:16 -0800
X-CSE-ConnectionGUID: 6pcFw2lcR3CeJUk362KIMA==
X-CSE-MsgGUID: 09YH1Mf9TayXswxQjgxKtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="12430078"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 00:30:16 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 00:30:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 00:30:15 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.65) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 00:30:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MogLglVaJsy24Gp2MFgJKFCNW5+EBBIVbmmvVAukH+4Bg62g7zX00gwVfAEIx7bLqgrBQQJCDjiIUa6nxlPUXj/tV3sZM4D3R5L98xatJpYV3PIyo5lXwNnhwkZlOwXyUWCDEOGrV+i56QEB8IEWyr0+J30Jnwu+lbqCPv1cfMadKwtM048v4ebCMq55temtzcLqZogMdSxy/bEotaqNNMxIjzq+UE55yWjEo5Mkq1Y+4jeyRLaIjT/TuKDzFKm54bSO/+MKzDilZtGNkkgFSJkeFFqKaeKAwMoTFf/6yIMaEAHAD9USvwx5PvZSkXNQSepVOt/o8KoStj5YoQseMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QERjV53Sn5P1rr7ff2cl4fSpG6YJe3sOsO0UrqBf+zU=;
 b=k8bQw2De8LG9wV+u3uHkFA3h3EX9Ey/FkCRPYug8ov4cMeXEAPKyvBw/JLdWjlNKprkzxnQ2V3TVnbSlImhFDHf2G/0ickcF/or/zyXBmYFxcwbHNYE2NJutINsDTUZmN0cEBFLvMKmSwdtf8ZRq4SeNN214HiKW6iNzNYQ8rAj5ctOfIJ65JvZAhrTOJ5iKT0XmUqQAeDQncIFTdQlUsyoB6KBC8vh7jHCvajLU6YJJtMvjWxqomDVIiwgUPQHwUMA/biKkpl3l9qr0YkGOc9ENgNqUXjAosNRYz537csUnlAmCXDpLpAx8xfqV8ZEoWGTTJLd/sFuR8PG0C/G1Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by CH8PR11MB491645.namprd11.prod.outlook.com (2603:10b6:610:709::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 08:30:07 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 08:30:06 +0000
Message-ID: <ef367e23-07a7-4933-a080-f9451b79132f@intel.com>
Date: Thu, 31 Dec 2026 13:59:56 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 08/19] drm/i915/dp: Check the symbol TG fit in the
 remaining SST BW paths
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-8-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-8-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0069.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::17) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|CH8PR11MB491645:EE_
X-MS-Office365-Filtering-Correlation-Id: d7d4cc46-abf2-439d-8114-08df67184630
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|376014|1800799024|23010399003|11063799006|4143699003|56012099006|3023799007|18002099003|22082099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info: bnEWQbB5EbXa0WTyWOjvBHo9wW1yMq5Bl5ertn4OoIAguLbwoDzbBBxQ3rTq3VPDLk8dnNumh1dfgMwm1nai66JIMZyft6vhVJN6PQKWdvCT9iS3XoR0vgSLKR8IKUH8G7gbLNFLOB6Vi1Z42rHBQCQlXZOGteCxovlsxM4/Z73gL3ZhIZC3MdtZxjzhVafL0ewFptts4UWN1vqfTohOjN9vvKGUrzyQL85vgeX4eWUzMhmaV4+1B1RT9AGZe4/ZUYceBL65oUo9GDS1hOrRf+1qJo+vOmgONfEQozHPClNX1OvNxx9s8fLKaznwTNVsLMtprPtOk5T25DIuOnT17sDQ/mGr5Oosnoon/K0Q9AgM2kJgMKh+RvU0DdSBGUW2wPOtU1J0qnD+JN8aQ999dpxRrpb2E+9tpT8MoxXKuPB2NF1E0MtE/75jKPw2Wraymh/Utflc2IuQRiz3kcYpNKiWUK/bARBDyWMw4smgc2fKfT1DlbybRNLVk0QB4v+ft3uY2tedB0wAecGcUkL5+FZXbqJC5PMteBg4HNLiwEWiVHp34FRcBErmeS8GmBFDv/m4+j5ADfSyW1930z5r/TlEFxG8vrmZ9aTnno6d2SUGB+aQURr9KvkwevZutoJBB3Qetmn1Sh/kAcJizDV16hKqmKl4GH8XNatrA+YBasQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(3023799007)(18002099003)(22082099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFJWYzU5ajdZMmt3Wm5YZ1g5bkZ4SEI1QkRsdm1pVGVjYjBwaWxvKzlvamti?=
 =?utf-8?B?bGpRcGpuVTVIOFBJL3dQUmFNTEh6QWNjMzdGRW1QRVRqa3ZRV1cxV3RQbFha?=
 =?utf-8?B?bG5IUzFqQW1KcFhhMWkxM25iVE92S3ZOWWw3MThvVzNjek5sZjIwUXk4QUQy?=
 =?utf-8?B?NE5wWUhUUkprSnRySGNBZmhyek4ydHkrdituR0s1NGk4SVN1S0YxZEozOXR6?=
 =?utf-8?B?bnhURW1ESEo0TStjVk5PYmc3T0pLN1RGaVRrYXdsZEFKMVZWb1o4SGd6Z05W?=
 =?utf-8?B?NHFQMEFXTmFNZm9lWndQN29nUG1kN0VvTGd1bjd5c2hkRUY4VUp5R3hjUjdO?=
 =?utf-8?B?eWpKTjQydCttc2c5U2ZHYklhc2lRTkM1VHNPU0ZtYUFlRmVjQVRDMlUrcUFB?=
 =?utf-8?B?ejlJVUJDazkwaWdHK3lXcjJJa1ROeVJmb1UrUlpyeklwZzhnT3NHSGVDRXp6?=
 =?utf-8?B?cHlGRi9pMmRGUWRHYlI2emtRZXM3Si93cDM5ZHQ2aCtydVRJSTlUY0dxMmZP?=
 =?utf-8?B?UncxVmlFRDN1VUwrbXpXTWY3Uzc5alRqTXZGOElLTlR3dDVyVUQwNUx0Skhx?=
 =?utf-8?B?c2lzaWdpYkFpd1Y3UHAwczNFeWozYUMzOEdUcm5obHdGY2RGc0E2M2E3N1g5?=
 =?utf-8?B?b0M5aUJ5VWtlWmFWbDhoYVVZRnc1emR0Zkd3UXo0QTdlYS9nbXh3dmJXeXNj?=
 =?utf-8?B?bFZlTXYraTVudjF4cCt6L3hoUm1zQjEyTnhyaGUzOTJtbHhPQkVER29INnRh?=
 =?utf-8?B?cG0zdGlnVDFDUDZ6bmNadXgrN1pLckN3dkVyamxzWkE5MjRsYzRUU0E0N0xv?=
 =?utf-8?B?WWpyM3dlVHJqeUxPZTVyaG1HV2dxa0NvTDdOTUIvNDZ0RXh2ODBqa3kxNkNL?=
 =?utf-8?B?dFpaamEzOXJzQkZxV2J0YXdNbjVLbk5qMWR6SUczcURNemd4ZWI2UEtYVGRO?=
 =?utf-8?B?c3YxVU5nR01QYWV2L3Y4UEVqVFBkeUJzdVBQRkxvU0o5R01wQmJrVEhLQUtw?=
 =?utf-8?B?dVpDOS95OUxWQktmSCtVSWg0a0lVQmJFdFNWWC9lb0tlUWRDQ3JtbElFMkth?=
 =?utf-8?B?cDFiZmp5bVUvTUVadys4Y1NEMVZRaHl0T205T2pIRDM2ZUQ3RXhpUytDdUN6?=
 =?utf-8?B?NzVCd2tIQWY0RHZ5S2t0c1B6MVVHRlY2SUc1SlJNdWxTSzBoUmR3S3JyTzdv?=
 =?utf-8?B?aXV2KzJZUlJ1RnhZb01YaXJzVmpyaDRNVVNsMTVaZDFnbnBqRDQyQmNnV0lC?=
 =?utf-8?B?RktUUEV0UWIvRW81TWlIbG9rUlZJTDltVGJyTjNDNmJObFBvb1JDR3hOMWg5?=
 =?utf-8?B?L1phNWg3TWNMWTVCUmZWNlJKdDdwL1JuMlhPN0FEdXpkUU9IbDIyQ1JsRHRs?=
 =?utf-8?B?blJjWldYYTUwc29iRDkwSmkrYW0xN3J1K3c1RnVPUnl6SFp2RlpIaGxNRi9E?=
 =?utf-8?B?UFIzaEI2YmNGVHVOM1JwemlUcXpnWUxEVU9ac1ZhMm5wem9sY1hvcFIvR1dv?=
 =?utf-8?B?d0JpSzkyVlN2VXM5dlpFL1ZiNGdrK3Fkb3lzY3ZncVBCWjNxWmQ3NnBheFlI?=
 =?utf-8?B?RFZvbDBPM3piRTVZSHVLbnkxTS93dk1zaHdBcE5uVXhieVk4dTJ3MVVYM04v?=
 =?utf-8?B?cW1hdklxL29DV2czeW9abzJ1dUZsMzRPT0hZSEUzczJYaDRWQXJOR2o5OFJ6?=
 =?utf-8?B?bU5OOXVXN3kxZ2x1TjVMRm1hTjdpWGN6eCszd0JIZkxUdTFsb05zQlNaRVR5?=
 =?utf-8?B?bnZTTG9IdmRNSllVZHZzblBPY0RITExrTlJJWlgvQ0Z4SGF4Y2NsOGUwaHV5?=
 =?utf-8?B?bmRQRkhJSUhuVm9lMmFQYlp2UU5LN3ZydjY5cURYZWdlNVBobVBzN2RRY2I2?=
 =?utf-8?B?YXE0WVNjV1VtK3RmYzYxZUU5NEFTY3JWNmRLY3M4cDAwS3V3SFJUeThpWUxV?=
 =?utf-8?B?c1dYWHQrSWk5cDRocU52TGdvd1NweE1pYW4xU3Z3Zm42VG0wbkdsZFl1RUIy?=
 =?utf-8?B?THYrdldwZDFUaFRXSExYSGNVZHpKTlFJMTY4dk9qektYeVRnSW1QaXJ5QTRS?=
 =?utf-8?B?V3Q3U0Q0WWdHaEpaQ1FHQlpzSzFQdmVTWVl2T1ZHMytNYkpIZHVTSzNiNkVh?=
 =?utf-8?B?RndxS0k4S1JIZFZKRXF2M3dLZXVjSllTNElTZytRMmNiN2xQL0x4Z3l5SUtE?=
 =?utf-8?B?czJhYkVIVGpRQVF2VEw0Y3RnelVBSWNvKzZRaFl5dWIvOFJ1YmZ6dVdOMjQr?=
 =?utf-8?B?R3llTU1BWk9mbFJDMGJuRno0QkZlcGZiZkQyUW9zd1ZDa215QUMvbW41TUVI?=
 =?utf-8?B?K0lCa0xFTUVRcThWMVRLc3gzNHRFRm5ySE9YTTgyamtCb1RkSERrcDhMQjJi?=
 =?utf-8?Q?arMbHTRVAfShERDOsQTPX7aotLgRaxMUoErxsg3DeqhgI?=
X-MS-Exchange-AntiSpam-MessageData-1: eyVaLTs+8278wg==
X-Exchange-RoutingPolicyChecked: R7VCuCFlV43XlXKIQRNi5ppwMct5b93keDCWu1KXf9Obm7rI6cVJUVQaM5l11N9oPfz1FfeMSQ4FHHeVaScMpDl83cYTveQCN3FUKBDA4DzbIensOuFfkADPSfam3/CiAgdWTUP9kO3uChHt9Z8Oh1qCDl/AVvDpRO2nzOTh/hFTK08QgWmmdZPQaW2AhGyTWVCXDZ/G5Hgoq1y2xGhUo7kALpxzuOtcq7MqqO3aC1aWGUjix1HvqOP+IY0wuwMNtgN34aj/2ssCpFmgLaebcKbBxpkeYjeMoMRV0Go4wzr04lnmfjzU77z8n+cWthxvPCGbzAnrz2P4SJJUlFq3rg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d7d4cc46-abf2-439d-8114-08df67184630
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 08:30:06.5287 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GqQU3RsH8FlgklKyAd2CTzDoW1JWIxGAo5GDHeF9Pp1QkGSYGTOuaKxw3oQKwL9l152AeTyUAIgbhYV97akV77dZAOf7VWrU76JdVLLdOKoq8VLxvVFRoMwZC9ky2/cB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR11MB491645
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/2026 9:07 PM, Arun R Murthy wrote:
> Some SST paths don't go through the mode validation and the link config
> search which take the symbol based timing generator into account, so a
> stream that doesn't fit the timing generator could get past them:
>
> - The eDP DSC shortcut picks the max link config without the link config
>    search, so check there that the stream fits if it uses the symbol TG.
> - The eDP link training fallback check uses the symbol TG aware BW of the
>    fixed mode, and doesn't fall back to a link config the stream doesn't
>    fit.
> - The initial DP tunnel BW is computed from the read out crtc state, with
>    the DSC slice count taken from the read out PPS if the slice config
>    isn't fully read out.
>
> v8: Get the DSC slice count from the read out PPS when the slice config
>      isn't fully read out, for the initial tunnel BW (Sashiko)
>      Use the symbol TG aware BW calculation also for the eDP link training
>      fallback check (Sashiko)
>      Check the symbol TG fit also for UHBR eDP with DSC, where the link
>      config search is bypassed (Sashiko)
>      Split from the SST BW model patch (Chaitanya)
> v9: Check the symbol TG fit also in the eDP DSC mode validation shortcut
>      Use the output format link bpp for an uncompressed stream in
>      intel_dp_config_required_rate(), as the symbol TG cycle calculation
>      expects the YCbCr 4:2:0 bpp to be halved (Sashiko)
>      Step down the eDP DSC bpp until the stream fits the symbol TG, in the
>      compute config and in the mode validation (Sashiko)
> v10: Skip the DSC bpp candidates not valid for the fractional bpp setting when
>      stepping down the eDP DSC bpp (Sashiko)
>
> Bspec: 68922
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c            | 108 ++++++++++++++++++++-
>   .../gpu/drm/i915/display/intel_dp_link_training.c  |   2 +-
>   2 files changed, 108 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index e58763224d08248acb9fe965c05a6d208b8d176b..0a01dc693a4ae66be80843ce0d4e3bcb3e2ed7e5 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1462,6 +1462,34 @@ static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
>   	return found;
>   }
>   
> +/* Check if an eDP DSC stream fits the symbol TG, if that is used, with the max link config */
> +static bool edp_dsc_fits_symbol_tg(struct intel_connector *connector,
> +				   const struct drm_display_mode *mode, int target_clock,
> +				   enum intel_output_format output_format, int dsc_slice_count)
> +{
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
> +	struct intel_dp_link_config max_bw_config;
> +	int max_rate, min_bpp_x16, mode_rate;
> +
> +	intel_dp_link_caps_get_max_bw_config(intel_dp->link.caps, &max_bw_config);
> +
> +	if (!intel_dp_use_symbol_tg(connector, false, drm_dp_is_uhbr_rate(max_bw_config.rate)))
> +		return true;
> +
> +	max_rate = intel_dp_max_link_data_rate(intel_dp, max_bw_config.rate,
> +					       max_bw_config.lane_count);
> +
> +	/* The compute config steps down the bpp to fit */
> +	min_bpp_x16 = intel_dp_compute_min_compressed_bpp_x16(connector, output_format);
> +	mode_rate = intel_dp_stream_link_required(connector, false, max_bw_config.rate,
> +						  max_bw_config.lane_count, target_clock,
> +						  mode->hdisplay, mode->htotal,
> +						  dsc_slice_count, output_format,
> +						  min_bpp_x16, 0);

For eDP, intel_panel_mode_valid() sets target_clock to the selected
fixed mode's clock, but htotal here still comes from the requested
mode. The panel check matches the resolution and refresh rate, so
hdisplay is the same, but htotal can differ.

For example, say the fixed 1920x1080@60 mode uses 138.5 MHz with htotal
2080, and the requested mode uses 148.5 MHz with htotal 2200. This
checks 280 pixels of Hblank at 138.5 MHz, while compute-config uses 160
at the same clock. Since the symbol TG BW calculation depends on htotal,
the two checks can disagree on whether the stream fits.

The uncompressed BW checks in intel_dp_mode_valid_format() have the same
issue. Can we use the selected panel mode for all the eDP symbol TG
checks, so the clock and htotal come from the timing we'll actually program?

> +
> +	return mode_rate >= 0 && mode_rate <= max_rate;
> +}
> +
>   static enum drm_mode_status
>   intel_dp_mode_valid_format(struct intel_connector *connector,
>   			   const struct drm_display_mode *mode,
> @@ -1537,6 +1565,16 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
>   					drm_edp_dsc_sink_output_bpp(connector->dp.dsc_dpcd) >> 4;
>   
>   				dsc = dsc_max_compressed_bpp && dsc_slice_count;
> +
> +				/*
> +				 * The eDP DSC compute config bypasses the link
> +				 * config search, so check here that the stream
> +				 * fits the symbol TG with the max link config.
> +				 */
> +				if (dsc)
> +					dsc = edp_dsc_fits_symbol_tg(connector, mode,
> +								     target_clock, output_format,
> +								     dsc_slice_count);
>   			} else if (drm_dp_sink_supports_fec(connector->dp.fec_capability)) {
>   				unsigned long bw_overhead_flags = 0;
>   
> @@ -2413,6 +2451,45 @@ static int dsc_compute_compressed_bpp(struct intel_atomic_state *state,
>   		if (!intel_dp_get_connector_max_link_config(connector, limits, &max_link_config))
>   			return -EINVAL;
>   
> +		/*
> +		 * The link config search is bypassed, so check here that the
> +		 * stream fits the symbol TG, if it is used with the max link
> +		 * config, stepping down the bpp until it does.
> +		 */
> +		if (intel_dp_use_symbol_tg(connector, false,
> +					   drm_dp_is_uhbr_rate(max_link_config.rate))) {
> +			const struct drm_display_mode *adjusted_mode =
> +				&pipe_config->hw.adjusted_mode;
> +			int num_joined_pipes = intel_crtc_num_joined_pipes(pipe_config);
> +			int dsc_slice_count =
> +				intel_dp_dsc_get_slice_count(connector,
> +							     adjusted_mode->crtc_clock,
> +							     adjusted_mode->crtc_hdisplay,
> +							     num_joined_pipes);
> +
> +			if (!dsc_slice_count)
> +				return -EINVAL;
> +
> +			for (; max_bpp_x16 >= min_bpp_x16; max_bpp_x16 -= bpp_step_x16) {
> +				if (!intel_dp_dsc_valid_compressed_bpp(intel_dp, max_bpp_x16))
> +					continue;
> +
> +				if (is_bw_sufficient_for_dsc_config(connector, false,
> +								    max_link_config.rate,
> +								    max_link_config.lane_count,
> +								    adjusted_mode->crtc_clock,
> +								    adjusted_mode->hdisplay,
> +								    adjusted_mode->htotal,
> +								    dsc_slice_count,
> +								    pipe_config->output_format,
> +								    max_bpp_x16, 0))
> +					break;
> +			}
> +
> +			if (max_bpp_x16 < min_bpp_x16)
> +				return -EINVAL;
> +		}
> +
>   		pipe_config->port_clock = max_link_config.rate;
>   		pipe_config->lane_count = max_link_config.lane_count;
>   
> @@ -3021,7 +3098,36 @@ int intel_dp_config_required_rate(struct intel_connector *connector,
>   		&crtc_state->hw.adjusted_mode;
>   	int link_bpp_x16 = crtc_state->dsc.compression_enable ?
>   		crtc_state->dsc.compressed_bpp_x16 :
> -		fxp_q4_from_int(crtc_state->pipe_bpp);
> +		intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
> +						    crtc_state->pipe_bpp);

This also changes the pixel TG path. For an uncompressed YCbCr 4:2:0
tunnel stream, intel_dp_config_required_rate() now uses half the pipe
bpp. That looks right: the old code calculated the tunnel BW using the
full pipe bpp. But the fix doesn't depend on the symbol TG.

Can we split this into a fix before this patch, like the MST change in
patch 6/19? If it stays here, can we mention the pixel TG effect in the
commit message too?

> +	int dsc_slice_count = 0;
> +	bool is_mst = intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
> +	int required_rate;
> +
> +	if (crtc_state->dsc.compression_enable) {
> +		const struct drm_dsc_config *vdsc_cfg = &crtc_state->dsc.config;
> +
> +		dsc_slice_count = intel_dsc_line_slice_count(&crtc_state->dsc.slice_config);
> +		/*
> +		 * The slice config isn't fully read out from the HW, in that
> +		 * case get the slice count from the read out PPS.
> +		 */
> +		if (!dsc_slice_count && vdsc_cfg->slice_width)
> +			dsc_slice_count = DIV_ROUND_UP(vdsc_cfg->pic_width,
> +						       vdsc_cfg->slice_width);
> +	}
> +
> +	required_rate = intel_dp_stream_link_required(connector, is_mst,
> +						      crtc_state->port_clock,
> +						      crtc_state->lane_count,
> +						      adjusted_mode->crtc_clock,
> +						      adjusted_mode->hdisplay,
> +						      adjusted_mode->htotal,
> +						      dsc_slice_count,
> +						      crtc_state->output_format,
> +						      link_bpp_x16, 0);
> +	if (required_rate >= 0)
> +		return required_rate;

Is this fallback intended only for the initial tunnel BW on HW readout?
intel_dp_tunnel_atomic_compute_stream_bw() also calls this helper on a
computed state. In that case the stream should already have passed the
symbol TG fit check. Should we warn if it fails here, rather than
silently using the pixel TG BW?

>   
>   	return intel_dp_link_required(crtc_state->port_clock, crtc_state->lane_count,
>   				      adjusted_mode->crtc_clock, adjusted_mode->hdisplay,
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> index e4a4a9d4b958bacd3fbc6003c72b4460ae555ca4..75a9afea4a63f50b04b8499f6270f762217ebe13 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1856,7 +1856,7 @@ static bool intel_dp_can_link_train_fallback_for_edp(struct intel_dp *intel_dp,
>   						  INTEL_OUTPUT_FORMAT_RGB,
>   						  fxp_q4_from_int(18), 0);
>   	max_rate = intel_dp_max_link_data_rate(intel_dp, link_rate, lane_count);
> -	if (mode_rate > max_rate)
> +	if (mode_rate < 0 || mode_rate > max_rate)
>   		return false;
>   
>   	return true;
>

