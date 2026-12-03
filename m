Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB89606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HvW5IS1Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 413C71127A8;
	Thu,  3 Dec 2026 10:46:21 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012014.outbound.protection.outlook.com [52.101.43.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEEFD1127A8
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:46:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oICOtsooS3nJbDiNqS9LMYObLkEdNKXV2LaMLQgsrk7Y7ibMliiF+nbuvmxJzIWw3G3TsRImteRKPvG+HYTmH6Zp2esoZdTGbYuqwDuZCVCTfWaYykc9chXxmQPC63gjg5RWDSp1tr5bD+IK/ChVMl5BdnVmO8q3hBCnXUDUJzwk3AsBRHZS4qObbdSCgpx3300gQK1R9+VYfse22scsiNEc4qSWzMdsEYZbogHm2ntYHQJxszawBtvj52/Z/ETT7mLjGueRbT7UquK+w2qcuncu/GFp1tPHGuvNy7g7kB1EenGTKkDyrOrTBjBX3e8vEjLe84i9LFtrc0VEqbRBLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nK7KSnWHjDGsC+FM3PiSPf7s7z+cuXKvJNuQjNnM8Kk=;
 b=iqU4HhlNZFQAh6kUbSTRxlszoTuVAqQKbfO2G9raJfbQgCATolJvAOiEPyflQ079dMprvsTl/vdTa1vUHsxZEKN8GxJ4TNzWlBGOmeNVqasgK6fgsKbYPK2u7TKwwfQMyLgvCmrlRfPKz7qDuMVML0HWsDsMTl46nKlnCI10eKsmUMmwgRDlRNcKH34ooQLSmsVigTZ66JGuIg+Vk7yb6T7P4Nm5Zl0C2Ym9UGQqDsvz8eZMrVRZa3D8kvNvNG0ADxD6n4z57fK3prTkZ+GLZdzMtVfoF3QDfUo13KnstU9keNLiRtFC49iVr20QycHQzeHXW6qzcuGb8Y+Aw0g3PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nK7KSnWHjDGsC+FM3PiSPf7s7z+cuXKvJNuQjNnM8Kk=;
 b=HvW5IS1QSWemmWPBRCKSWQ25JRbAMrdWWp7Di1C31OPjJ2VGZBdtsbPAviKDC+dce4UOgZGhhm/iSzx0+LqBca0VIIco5pn5dLuWszS2+kA2JXlvNG3oHjHByY4VmVjZUeqXnkgjN1HBib4wTxgRwC2UuhnnHW82YzbNVHrnaCsQDBB+Kq+C8v/q1YRS41lCqCEwzuzE92IHJFmMwcyom+tmJJGTMJx6sxLD9yRINe4HC/k7rS2OzWsIxa2SrDEaZoLmwYx26bNXDeehuCnLCEVpmELWVVXHdtBdtEy8dvQ3LfDCequx64XYQrNq9bzEVj7HFPjqJErqdBRSKOssjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by SA0PR12MB7073.namprd12.prod.outlook.com (2603:10b6:806:2d5::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 10:46:08 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:46:07 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Eliot Courtney <ecourtney@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Timur Tabi <ttabi@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
Subject: Re: [PATCH v2 0/7] gpu: nova-core: gsp: add r000 load+exec handlers
Message-Id: <179629474365.3388146.12135896994351764982.b4-ty@b4>
Date: Thu, 03 Dec 2026 19:45:43 +0900
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TYZPR06CA0040.apcprd06.prod.outlook.com
 (2603:1096:405:1a5::26) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|SA0PR12MB7073:EE_
X-MS-Office365-Filtering-Correlation-Id: fa2eac23-cf26-4174-651b-08df512aa2ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|10070799003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: S5wlTo9iwVsWw9Usf737vvKyZpaeM1l6ivGpt9Pdl5HRIhxMpURfgxdz8sGag3Oh4Ft2YwXZLDMjVQ0tu5Nvshu0ZPqeudWr0P2cXNiN9BstdpgWZKWtAD4yBmM3VOKVS9mPrQ+jM6jRSb0Fdq4rHfxl4+9DXM872fpAg2LJW/EEP1VsJowPDI+WedotRMNntf8f2oS+265aiv7PadpKGsfkl9sewNQ7kJXiDmHVT7tBqUoy77NHKC0JFr3rgAkqhVuCnOXt6PC1ehYLnbOJ4Woe5WdKFWPeqDPRn752nz6Fm5AmTuR0px+UqPqLHFZMKlQOMoZLKyezf0TwEM3H3CPqzXKADwnIWuKb0w9O+U9lBzE+rkJ83ZYeg6DKzJNlIjf2j8h8NQpaPxZP8eKCSpsr0XS8x7GgtH9LslejWToLwbZ4WZ4CjunXfr0zv05Saw2uwm6ke3iBRMBpFcLHb8cMjxxKKYrsz/gXWzNJc/v1u1IKBeg/zLptoyMUFB7Ag2xnMKA5Vis6c4+9T6nQpIFdgnrqE/2hTJbSRrps7wYuNNuTWPZxAZpHfvOgyFiXgbE/qo7evTd1ei8HNKhxwTCirQMlWIKlDvO/PnSI3jtBgDDw6bu2povsaTAaeY0WvosAsHOtoDfVH/Ma08OfmxuiTbNi1ZEW9F88+63opnw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c0hJa2tORHRCSzBQK21zQXM1N213N1kwbGNYQ1dpZ2xPelcwQnU5YnFoVlRx?=
 =?utf-8?B?UGlyRVM5VnBzYmcvYUJzNXM5aWl0L05ZS3hVVVFIMWtWY01JY00rcmZVRito?=
 =?utf-8?B?eVhxNnI5aVFQa2xxU1ByN1pUUWxzQ2x5QkFYUG5kcXo1eHh5VjgvdnduMmlW?=
 =?utf-8?B?SUxJMDZjZEVic2dHUGw1TVhwSERhUHA2djJjQjFOV2NONDc1cGJsTjIvOEdv?=
 =?utf-8?B?TUV6eWtCcUZ0OURJWVdSZkZ1czFjUkxhNFU1aWhvQnh2OTdtTmt1OW5xR2Ny?=
 =?utf-8?B?U3ZpQS9GV3RycDBsVGNjcWpmY1BCLzkzZDMvS2t5N3Rjd2ZyR3VzSGdkdkIv?=
 =?utf-8?B?TXUrcC9TTjBYeXd4eEM5SlJRNEROZXVDMGZjUGk2MFhGVmJ5andsMEc0UnQ0?=
 =?utf-8?B?dFh2MEN0Sks2alFvL1NxM1BrazBUYUVhdFU2TUI5MlJuSDNnMmk3Y3ptU1NQ?=
 =?utf-8?B?WWcvVmhWMWVPMFVWeFpFMWNXRGM4T05acUtuMm9uM3ZCcEV5K2ZWamNpU3lG?=
 =?utf-8?B?VE9YdU0xWnBJRnArak5UbmxnaWNNQXJoK29sT1R1NDQycDNSVHVUWGV3dHpz?=
 =?utf-8?B?c2FqdTlKZXVFS1VmZkVKRmlHSG53OUk5QzhmZ0l5V0N0eTZwUC9rR3A5RFNr?=
 =?utf-8?B?RlJFMmkwRzRPd2Q0ZkhYWFIzMm13QlNaV0cwQW5wbTNFV0lUT0ZZcmJRb0VD?=
 =?utf-8?B?ZkczS2Z4ZUk5VlkxaUtPa0l0dzFaREF0ODJXRWd5blJ0SmZrRmd2ZFY3Z1hI?=
 =?utf-8?B?aTN3SDRlWGo0RE5jMFFjUFMrNkFHZWVSbFQ3RHVISFF3NXcwMjh1eFhSNkNT?=
 =?utf-8?B?UjJQaHRxRUtPTDdyNEsyY2cydTdxU1YyNGlUWVRTN2JGdWRkWjB2UWhKYm02?=
 =?utf-8?B?aFJlSDhMcEFuZXN6cWFraE9LZlJFSCtaUGkwcTBIdHptTGRuTGpzd29IZzBE?=
 =?utf-8?B?LzBick91UFkycFlnNGd4ZXk0OTVENklBRmxPeG42NmZkL0YwWlkzbDVEUmNp?=
 =?utf-8?B?L0Y2OXowVld3SnFGWVVHOUpsT1lBVG51NHVSMmEvaitOZHh4RE8yQ0p5T0JE?=
 =?utf-8?B?dVNpMWFFT2JJUlNSemFyajdRYWVFYm5WcENieVVnbmdvbnByNCtRM3VyWXo3?=
 =?utf-8?B?Y2NWNysvanJTOU0zQ29uYnBsdDVaRUNjRnhBeE11ZEx3VTVmbXk2bkVlcWVy?=
 =?utf-8?B?bEFmZGZLR0YrTWtCbGdEZ0QvN0ZhVGNydzN2WlZWMytQQmRxbnVBT2dHWEl2?=
 =?utf-8?B?M3l6N0NjSm5QUDMrUXo1YWcxK2Q0ZUZtQm1qbk9aUitsdCt5c2VQcjdGOTVr?=
 =?utf-8?B?QkNjYmVwblA1eFhPbE5Ma21Oc1JIeUhJd1BnTkM4YmlxSEFtcy9OcjY3OVJM?=
 =?utf-8?B?OFhRdDVMMjZIMVdTQ2pUcDFGbmRFQkN3Y2g5QXRRKzR1ZzgwTGZ3Mk9NbGtY?=
 =?utf-8?B?OTZpc0F1cldENWlTNVdObnV0M3dIaERlQVNTK01RMmRYQ0duc1FUVnZBTHJp?=
 =?utf-8?B?bWtmWTJsYk91bWh0RHM0b21yYk9HV0JvTkJuc0FXVUJoR1dxMmhEdllTWHYz?=
 =?utf-8?B?Zi9VYWw4Wlk5S2JqWEJmaVVZSWl5SHZsQm5aRVN4Vk9SM1IveUh1M2J4dGly?=
 =?utf-8?B?L2pkWXdjT1A3Sm9raVBTdlVJNkwvSTFJUmhXY2dodFNvUmNlVjduUko4YWhj?=
 =?utf-8?B?a29NTTRlZzZYSnJYQVcrakZMQTBQRjJvczBWQUVwbGpwcEFOak1XcHVEeStQ?=
 =?utf-8?B?NHl4S21ZakpqWCt0WUl4QXZHdGJCSmY5NHJMa3lEbVM4N2RDN2VJaHBZWEdQ?=
 =?utf-8?B?YjUrbEtEb0tqVS9RUldETHk3dlZPYllMa25Ddk9TazBiYStYTnBlY3ZNTUt5?=
 =?utf-8?B?ekdqS1VNVjd0Q1dRVjdENFF5YmQ0Z3RUQVlwQUhXQlQyZ2IvUXlMMEhvRkUx?=
 =?utf-8?B?RllnYlBpaEpUSDhTZENZVW1yMFV1RzlqOFNwc0l3MFd6cHY4b0ZBNS80VDE4?=
 =?utf-8?B?WFlPSk5BbnVNaUozZnczSkVFTEFmTWp4Rjdta1BHdmJMMENFeUpuMkJEUEFF?=
 =?utf-8?B?RUg2ckVIQUhkMnV0NGx3STU3c1hDeUFiZktZYkJCcGlya2xkUTdRNktVaUlh?=
 =?utf-8?B?cVRkOUZ1S1Z3d2c4QzRna3NUZm9zbi9rYlVTR2dBeEtrMUNRLytPYmx1ZktU?=
 =?utf-8?B?Ri9Fb0Z6cGZoclh3VzFzRExHeS9mSWNxWm5UdUt2ODh1KzdXN3FZeDB6SzYz?=
 =?utf-8?B?aGprSGtGd0w4MEpQbDVlSFV2NjJ0M0xkdkpaTkM5YVBWcDZKZ1laNEQxL3h2?=
 =?utf-8?B?dXEvMXdVUmZySUhubWVGcWVLMzlUNEMxNnpuekZLdHlid1hVQlN4VVVUMlV3?=
 =?utf-8?Q?7vXRvNObKPcvkX+a4Zj8x5Bg0qeHBmUFB+ic9u2GPOmg3?=
X-MS-Exchange-AntiSpam-MessageData-1: XPyH0F2maDqDgA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa2eac23-cf26-4174-651b-08df512aa2ff
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:46:07.7858 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VMNxONgfvxko0T8J++1WoPOfK+PEehDcj4KOtZ2u9rwZbIDirOP90Z90yWlgTslw9AyHUTj/sqnC3UUaTcXRgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7073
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 21:06:32 +0900, Eliot Courtney wrote:
> Patches 1-7 from v1 (the falcon `load`/`boot` rework and `zerocopy`
> prep) were applied to drm-rust-next, so v2 only has the remaining r000
> load+exec handler patches based on John's series [1].
> 
> This is based on drm-rust-next.
> 
> [1]: https://lore.kernel.org/20261120044704.165223-1-jhubbard@nvidia.com
> 
> [...]

Applied to drm-rust-next, thanks!

[1/7] gpu: nova-core: falcon: factor out the wait for the GSP suspend
      commit: 92e3fa9f4bbd255b271a052a2843eb97696b2b32
[2/7] gpu: nova-core: gsp: factor out the core resume
      commit: 81001818e7d3494e5601bb269935bf0a1d56d586
[3/7] gpu: nova-core: gsp: fix resume_gsp_rm()'s error messages
      commit: 5894d1ae93dd3397f43de8e15906ae262524ea34
[4/7] gpu: nova-core: falcon: select the BAR2 engine ID for DMA transfers
      commit: b1d222a66a78e2131ad096e543f1ad7b00dac01b
[5/7] gpu: nova-core: gsp: add the r000 load-and-execute HS binary handler
      commit: d6be3dc4621dea337e95b7d4bb8ab71d0635048c
[6/7] gpu: nova-core: gsp: add the r000 load-and-execute bootloader handler
      commit: eaae12fba27a294862325283b7a097da0b848664
[7/7] gpu: nova-core: gsp: add the load-and-execute event dispatcher
      commit: d9da44362d77bcbf1f5bfd2ba1c514e776fdb07c
