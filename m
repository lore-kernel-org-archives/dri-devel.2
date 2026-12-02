Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128A4606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cJ7SpBSr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 726BD112495;
	Wed,  2 Dec 2026 19:53:15 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011060.outbound.protection.outlook.com [52.101.52.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EB0E112495
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 19:53:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NP8OEmqQaJRyRc6lWAArksatp55APDIlsCmv0uCUmkuQG8Y7QN2geskRRQcJ3ixFYe5HogJUZVH1qHGdWuMVgx8SarNrRaVL8pPz3ju1Vn4ZukaFhJlx/DfyVHRwD1N173OepuCU/lD0tpnzDoaDJzScsH0qhNxIo/8+gwVIKgMHFtPjSg2wWyXdNf5kZnsB5n93z2pb4FvMEaGqJHUiH/X+2DPsoEXvKWutwCiSEKjaXd4mqNpmeA8m6HBAg2pZtrle+LtDmuD0iPru3eLo4ZhBlwkXo6v9DnFDgKvrgO4OBUTPwT4U/tSZrR5TJ/UnbcRNG5CONizWNkWM6zcfJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z+V10sDzDxRGlaSgcFBNhoAec6Qe2o06VxDdLnPdHnM=;
 b=QI1N/39JFb2GXGLIHuBUMIopklERIrj4JpDpvP15ysDJAyehm72xwjUzR8SB3P3gAl57S7kupx5hboBoJdMC4d/kLs8l1Lasqf5S6g23g/7QQGQNHSafu1SX9QM2BL0y21F4SAuuG7UN8HR3MCjSSgf2+plCSvs9B/rDX3VZgGf6Hq/yD3IghqAQnywTtAxR8Z6hD95rO9obEkCAV/ZHJdUl+xuC7ubMMApgNn6ZLdVtKmm8kIZLesreiRS6HVE2KnF/pGlBUYADcxsWiC7hsx+bYbvkQnyJjyMaSQpTlnJq6nq8bTVx7oFXrYjmiR49Enob3u5gFZ93MHSEifTg/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z+V10sDzDxRGlaSgcFBNhoAec6Qe2o06VxDdLnPdHnM=;
 b=cJ7SpBSr8pHZU3aC6aQiuc1Z6Rz37oLyX/7LjWaETDZtJR6ScESP8mxrAgpAvni4yTol+NXNcddr7BAuBx+osOAaAu95wjSYIWNCKf9gA7V/iIeADtXBzb0uIawB7eqvezmCFva2Szy1qhPJcG6n1Ccsa5yuhHn2bq9jpunIghS+eaJY/LkDToiU5a/B54UuPyFYKPYg7LS/CxGdJFhdKiIq9Lqabcn01/MmNXeUVYT0S5w5diLCt50T62QnG/gUC18CxQuJt38XuT6kggX4vvwVTpeSNw7DIKIdfdxbO9Yfnv7h0dwK0DyN617ibu5WCyxDbtaaODtwpM8f2h3kFw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by DS2PR12MB517653.namprd12.prod.outlook.com (2603:10b6:8:70a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 19:53:02 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:53:02 +0000
Message-ID: <6759f8d5-67f1-43f7-b847-c308673b6786@nvidia.com>
Date: Wed, 2 Dec 2026 14:52:55 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/5] Rust VFIO PCI support and NVIDIA vGPU driver
To: Gary Guo <gary@garyguo.net>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, rust-for-linux@vger.kernel.org,
 nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com,
 boqun.feng@gmail.com, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com,
 aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com,
 linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com,
 kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org,
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
 <DNAAVFHNUWQC.1SVOQS0MZ5UWW@garyguo.net>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <DNAAVFHNUWQC.1SVOQS0MZ5UWW@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BL1PR13CA0247.namprd13.prod.outlook.com
 (2603:10b6:208:2ba::12) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|DS2PR12MB517653:EE_
X-MS-Office365-Filtering-Correlation-Id: 3915cbc7-ff5a-4d3d-8023-08df50addf71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: BGK9NSn1g4c8CYi3/JW4MtZpnHl6VJyBXeVltygfg/1rkzPRCyiuAykrm1lu3bvF42wfM5rSGnGDs7BB5iaVdcd48Iip+S6ipI8Xcg1uBhWHK9vx16SEXdZ9abJ1brWEKxEGXoFuGFwMfWZKLgSYEgUj2r2+hQYkxyWzu5cuuMnWdYT3ZA1hhWkPmBKrAyuRbRru3chIY8WjfMG1Vv/U5093Gpo1/5SITqM+MsqKwZmA0v+dYerMwfy23ABLVbfDjk4/q3QF0YONkgIUPaEXFVQjflQBqDz6ctrMiyAaHXs+ri92fjC1/haQdC2Lwh03W8C7MqDYAmKbloFLwyh9sWPT6nPjJgaAx7LuQ2+Q61TKm59y0L7GJzW8MwICn46PMX6RipaXkbGbCdjnDOR6haE2s+gbJ/pGYTATg5hSzFI2rFt+We9sOO6cvqpZltbGgMxOwpwDPP7ooa39aC0u0TEiovgoNVpfH0bPJiVze1c6a6q9SVOCxt47mdy/4W7iMik4+CReWmu1wCpcaOcGcDJ7XobX3dum+WmYca811ID7wXKdbTFRl4en3kvlW9DXzSBonTXAFBf26G7gVJr6dlUhEWTxPu8rRwCtQpm7+lvHyAPPhJ75vbW03fbN5KtO9+riMo0tkWi54OTnXLZGOK5caX9nSvId0y+ogclHJNw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR12MB6549.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QUZRbUZzSWFvQXhzTDlGS2xZd3d4dm9sTUpOVk43T0t1UTBtUWM1RkhjVXM2?=
 =?utf-8?B?UUxWRjlwSVdBU0VxZnFZbS9ndVo4NUNWTzhNak9NWlRSZis4blNwU0Nxejgy?=
 =?utf-8?B?OCs4MmMwUnI5dWtVTitVZndOSTRLL2RDeGZqUjJIY2tzY2NPNkpZR2pLTk8r?=
 =?utf-8?B?VjRuWHlCTGx2Z3luOWhyTVorQWhndjBhaUFmeCtOYmF1bHd5aFlTK2UwcEd1?=
 =?utf-8?B?VTZYcUNWWGZpR1ZQbmlBNW41d2lad2lLcjFkaXBscmJjcG1qMmNBdERmdUtV?=
 =?utf-8?B?cnp0MGQ1OEQ2dldLc0VVcEQvQ0h6czhRUzdla0VZbkpWdE5SOVBpZU5CQjdy?=
 =?utf-8?B?YkNTSGg5QW8rbW5ocG5hdDVnQi9uWmROZzN1aEZKaTE4T09NS21YRmtJTUMr?=
 =?utf-8?B?a2h0ZWpWMHV6TVBNdyt2RXYxT1VhVHVOV2U0T3V4Sm5iNTVQT0Q3YVZIdTlv?=
 =?utf-8?B?dWZXYndNSHlqbmV3SzNmaUhKZG5kcFcwREtQd0RScDNKVFRBVnBIU3FQV3Bj?=
 =?utf-8?B?NnRaemE4eXdlWS9qQ0w1RUtldHVvZVhRWE1wQVVwK0VRNTdJN3ZDTStQTFpN?=
 =?utf-8?B?ZXg3MEpHY09LNDVxN1NKdHJleTYvM1ljcnB3VUhZS3hDUjgraHhzM3M2aGNp?=
 =?utf-8?B?SnQwRnhRODNKOHV0V2VlOWcySnFhNmNXWnMxYmhLTktCNXJGUG5CVGNmUGx5?=
 =?utf-8?B?N0prM0NqZ2hwaVQxWGd3ZWswUDhhNWVIQ2tZUVAzenJMTWcwODFJTndBY0hF?=
 =?utf-8?B?OXJsMTRHTEhKakg5OUptY1BYOUNJS1krR2J6aXBmY2E5MzI4bHJGWUhGOFdV?=
 =?utf-8?B?QWV5cGtubXJCZk9LK2R2bVRLdTZMbHB1anVWWHVneFV0TmtrOEloSWIzUWZa?=
 =?utf-8?B?K1VPaGJhUGRxclZWcFVIRlNseFF5SSt0ampxWTdQbmR1RTM1VHhLS0J4UC83?=
 =?utf-8?B?ZlBaMXFvcWFlQUd0Tnd3aWl6emg3UmFldzkycnVRU0RZMk5SOEdlY3h6R3lr?=
 =?utf-8?B?STZPNmpTb0t6cUpEMll6OFFWa0dSWGFmMmtzWkNTWWJIZWcwUXJOQjZldTBN?=
 =?utf-8?B?R1dmdkF4cUxJbG5OV2Y0bXJHWE9aZFNiQUtPSE80eHoxaEFWUDhDL0pqOEFJ?=
 =?utf-8?B?WWFEbFRsN1dHK2RvUFh4b1BxVGlZZm1pRGwyZnpwbmp5NU0wL2U4TjRQTnpD?=
 =?utf-8?B?M0VMaW9LMFphWDRucXhYc2dmVEJlKzRZRk9VcUUyZ3A2bkRIUTFvVEU4YW5i?=
 =?utf-8?B?dDdkcUZqOGpPc250UTBYZXBHTGFDRElwaWJFZWxUMy9VYjFiT0lxcUV3cUdN?=
 =?utf-8?B?YlRXZHRRbC9FeFBia1QzUkxwNzdGT2MyWHhZYnY5VXUxTkVxMGdMQyttNC8z?=
 =?utf-8?B?SGdDQ3creTlyMUpnKzBrRFl0Z1BURTJPRlVqYVlidUlwY2ZLc1VEK2RCbVdl?=
 =?utf-8?B?Rzh6eFBlTVFueUdWZFdGYWdPZXlZaTR5YVNnQXQ2SmZuamFMTjZMTmZYMGVH?=
 =?utf-8?B?ak1QS1FVQnFkVWhSdVd0OFlCNExzaTFSS1dMN3g1TW9yUWxKUVZCR3ZETkp5?=
 =?utf-8?B?MVpTUWo5S1BUOTJQTG1WZjJVZDJsZTNEQ25WNWM3akhKVnpLRjBJUmNMT3l0?=
 =?utf-8?B?NFBzaGF6dE51UjFsZSszSEdGVGl6UDJPZXVUUnhBeTlXcnhEU3hsRTQ3VE1T?=
 =?utf-8?B?V1drcjdwMTVQQ3kvUXRTRFdyQ3NHUmwvYzM3RmlNNFllL1JHb1RCSGhHdTVh?=
 =?utf-8?B?c0dpWlVlSXNxaFRtSkhNNksyOU52M2RmRFFCSWYxbDF1LytIZnpxYmpqakJm?=
 =?utf-8?B?ZDlERElRTjd0WlZhL3lpd1RBMzJxWEdlTzVaWUZyZnZ4SCtUZEZnUzJLVDFZ?=
 =?utf-8?B?dFBMZTVVdzZITy84aExjS1owekd6ejlWNFYzVjhMRFZsMmhRNmV2YVpjUlpP?=
 =?utf-8?B?NzhrbWoxeVNnelZpVkUrQmtaZUk4d3ZuMVN0bVRLMTErWTdrVHBCaXZHNmFv?=
 =?utf-8?B?MHVqMnRQTWo3SGhYbmE2dHB6VXM3Mlh4Wm4yTWxSK0ZjT1ErcW5yZmxTa1ll?=
 =?utf-8?B?aDNZbHI0VXlBalU1MGtiQi9yekE2TlZKNkZELytCRmpnUkkydmNRN0FjTG4z?=
 =?utf-8?B?M2hZRkdRV2FNNWMyWG0zRlByRVNSaUJyTnEveURMOFVTUTZEclZhQURrSURj?=
 =?utf-8?B?Y2pPTDJRZzViR01jcUVmaklCYTkyMTZNeHdkM2xpbHlEZTdRYTJ6NjVtcW1D?=
 =?utf-8?B?RVlXdHpzenpIVXFUcnh1SjNqVi8zUDFQYTIvOHVFUUR1S1dDN2lNMkZIYkxX?=
 =?utf-8?B?NU8yeG02aVFsZmVLTDZoSWlqT0dYZ3lvR2dxbmdCY2hBZjZtVjBTQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3915cbc7-ff5a-4d3d-8023-08df50addf71
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:53:02.2614 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QxRr8xdtwBIu/7Wq3ZkO3GlNfIPYV1Acm9osKprAr22Fy8M4YD827Qa4ZnMQbWnsvm8afLTw/2196PXQ7WlR9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB517653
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 9:01 AM, Gary Guo wrote:
...
> Which tree is this created against? This doesn't apply against rust-next,
> linux-next nor drm-rust-next.
> 
> I checked that the status of all 4 versions of the series is "Failed to Apply"
> on Sashiko so this series never went through Sashiko review.
> 
> Best,
> GaryHi Gary,

Thanks for looking into this, this vfio series is based on Alok's vgpu manager series as mentioned in the cover letter:
https://lore.kernel.org/nova-gpu/20261124135937.18583-1-alkumar@nvidia.com/, Alok's vgpu manager series is currently also
under review, hence the vfio series will need to integrate the vgpu manager series in order to apply for sashiko

we have an integration branch with all the changes at: https://github.com/alokk-nvidia/nova-core/tree/nova-vgpu-wip-20261201

I will include the integration branch in the cover letter for next respin, but I suspect sashiko will not work properly unless
the vgpu manager series are applied.
