Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DD8606A335
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VRNxiiBc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05A3910E1F7;
	Tue,  1 Dec 2026 06:04:21 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010038.outbound.protection.outlook.com [52.101.201.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA06510E1F7;
 Tue,  1 Dec 2026 06:04:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c1BMeiy76kI1MCqubjxG1d3b7eMv64fhnCW8yfAArGDXehitnIHY/cg8lQ9zd+2zyf25m4anwJFcX0dku7EDKweO7kkJ+KuZWGFxWydSGFI1zEuiU4OsDsHeOaae68rIJklQWpUn621gcRRiW8SYYmD9f2HIFMY6kMJ64TS5OL/aVsHOGw8xDuPMgS8ZPB/ELdG8oM3V7DHiJ2beecij0N49LJXMuMbCtNHHtnwH2M99FcWlNa6+u+nbu3zUn8FsfnJSMHU+5oo1OklDyXqGKK7Ryy2loQ1AV2IEIP3xoC3C1CumaglX0p71QyGxaQ+zRLazGWnY62eY9ewNJD72yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cDU7jaHTt40Mx6dTzjRosN6r0JMkdWvV796VRrtweMw=;
 b=AqzNKfIpUa4NXiXJbsNmnvgJFQl/Ukh6ZmSl3+K1Mzbq/zdk0tMLB9erFdOq3kO5Wgfnhp8sCcJOpH2zuzG55O2xIrNse46HdzyOiGXjdhTwjDAmsp0FA7BIoVlHPCvrQslGdr/5PPSPGJipYcr7XhDdmrZRXWD5dEa/Um/P3LyIpjdwpPkouJfP3xyG8U61wMsMjmn4850cOQ9EbPBioZhApaJxRkaKWC/fsg7PTX+PNx48edCcf7uIxMZdwJhnUzHl9YOx0v4C2Mu7IPO6apvNktiLo7EPDkbBwT3xh7wavgKOQNwEoVnkjGJCfkgHkqObvtuDV8Epg5EOHADTkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cDU7jaHTt40Mx6dTzjRosN6r0JMkdWvV796VRrtweMw=;
 b=VRNxiiBc7cMYgn33FAThYymt6ag/QTlLj9Tu+4sD1S0UfL/rkzdufag7CVnxHbweCYL4MmUXjBlsTA76nQyHkBaWGt30flugKqFWUjRXg3Kg1GDDAql84a0RgSA7RBd7jyP6eMGb5LAf/ErZiqm5P3+vHz6JzfrnPGRavAImL+LgnSwcGChT4VIL2IreBj7OIctMTy8px5ySYd5imMx39aKwlA7QqpHaFn9NJmTqkF2Lud/Cbotl68SjCXgwa0v4l9MQr/d4rfjaOh0iCkEoPu9mKoN8EOQgMJUiwdehzPal+ht5XMdlBGU0K8tzuStRozOjptr6o18GAqqFqE4DmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SN7PR12MB8436.namprd12.prod.outlook.com (2603:10b6:806:2e3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 06:04:10 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 06:04:10 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:04:07 +0900
Message-Id: <DN963NXJLITN.FNK72F7L2C50@nvidia.com>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
 <apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>,
 <xinmengs@nvidia.com>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v5 02/35] gpu: nova-core: gsp: pass boot context through
 setup helpers
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261124135937.18583-1-alkumar@nvidia.com>
 <20261124135937.18583-3-alkumar@nvidia.com>
In-Reply-To: <20261124135937.18583-3-alkumar@nvidia.com>
X-ClientProxiedBy: TY4P286CA0119.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::16) To IA1PR12MB6411.namprd12.prod.outlook.com
 (2603:10b6:208:388::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SN7PR12MB8436:EE_
X-MS-Office365-Filtering-Correlation-Id: 6600c6ec-4bc9-49c6-8eb3-08df4f70eaa1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 9cmorOw/IPwMeb5yRA1YMhj1BNOl+R2eV8HOeTmu9nq9kI6GDO+3NYumFWM/HtO0Uh6UAp6wGUPhOkgbbZwcaLA0H+koqUUwWqEzaqtIM59DN6CoXV7xso1QiZFlIVVqKACou31q86v1w76+M3tpkfUPvGgBckKaHNWXoZLLnkUBdX8w1oVxRLClutsJ0W35p37bsuStHPW7iphAScM1LImYiB8i8t+WgXYRqu3G+tzHQlKvwWYQrePRkfHPKE8S2D5ej2hx3vV3pGHyQdH21LbLeC1Ffm0B/J0jCjyxaoJMKh+ufsu+jr52K8tTv8NZBg0C4vof1j+OKj/jV0BUVqQRbRmQW9JcM8uUjyimEE1MjogujIQ3Vc2iSVcVIKvzhL7YDf+CX7ib+0moWJc2eggbjk7G7b1SON8KIkM1klQm8vHx/8+Z1burHyqm05dxhpfDpzSI17qf2gV96HqAiBfAJ+HmnKKm5Hg+GLsuns+C28A+Wm7gdZCuQZAKWDn7k6rxuKpi8rNadK7Ye0TpQWXGr8jhOur3M/9wqVvgIi6maNbuY5r93QXy5K2j+o/7+q9NnGrLU6XEfLAr9/t0pgAG40uJJqqG7pYFui6158vDmkgTRjotaFmoUPbASOUc3BuSj9oGxwXD6dfpAfmkLe51JHEF0a0clzKMERpUaEM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S3JxT25TZ3RrdVM1QU5NVUo4VEpVUU1YM2JGRlkzY2RKd2kza2ZFczBWM29r?=
 =?utf-8?B?N3hNeTdjMUFjcW42NlFCTjJScnY0Q1V6UjBKQjliQ1AzZW05REZ6QW9BSGdo?=
 =?utf-8?B?eTZrNXNWSERuVWovTThGb0ZFdDJ3bTJiQWJpT1lIUm1xamZoeUZTWklYbVIz?=
 =?utf-8?B?ZXZRdE1lcnduaGdLY3pJM1RvMnBVVmlLOU5mRW9Zd3F6Y2dITWlBMmZvU1Nr?=
 =?utf-8?B?OEZhY1ZBSDRZdHlEazFxUjJmMmFUMzVyT2VaVWUvNXpnUlRFLzZHK2hKM0sy?=
 =?utf-8?B?YSt3aGJuUVdsbUlDUzJzazJSaGV1S0VjK0FqUDc2ZkU2ZldzS2d1Z2hobHdp?=
 =?utf-8?B?ZXZYTllCM1ZWZ2FUM0pwRW5DUEpOZmZLN0NhYURkRGhrRU1qVlZKUTZvb1ps?=
 =?utf-8?B?bmU2UW9CRzViK29YbytaU01rOEVOeGM3RFFFRVh2MmF4ekxWUXh6R0tiVXgr?=
 =?utf-8?B?NWgwd1JvZlpzcXlmeVV2eXFZbTlINGRzdnZSRDJHMi9YZ3g0T3BzTDJZMkZ2?=
 =?utf-8?B?aUlSamgrVG5SYzFlclJlVUdlZXI4V1BBYmVYM3A5NkFldmVKbFp5dkhOSjRx?=
 =?utf-8?B?SzlFeHJsd2MrRWdqVVhGQ1JrWU0wUFFLK1NCb3FlZEhEWjgwSU1kWVJIT3pZ?=
 =?utf-8?B?QkdKandWUDEydEUzeVMyWnpqUHFSdnpiTmhsYm5oYzRJSmtoNzRlUnRRQTg5?=
 =?utf-8?B?QVdYeWpCTlBBMndSQ1Ivb0ZQNjV1NVc1blNXWFdKeUk0QU9xOVNndi83M3Vm?=
 =?utf-8?B?MktvZjF1WDRGL01LcHVyNzNpZVR3SnU4a1BES3g4MDd6WG5yZmE4aVNBM3JU?=
 =?utf-8?B?RVBMbFpwcUhWclYyUmtnUTZ4YUVQRFFtNG9KUEM1M2xVSmR0Y2ViNE1LbWFC?=
 =?utf-8?B?VmJTRVVxVlJYWEVvUGpQakF3VWRST09uU25yNEpJanQ4YkJlRFhTWVVFb0dJ?=
 =?utf-8?B?YlJoMWxyNjFGOXhHM1VKa2l4NUVaYXhBSCtRd0Q2UGlBZE9PWVZRdmVBOTZu?=
 =?utf-8?B?cnV4VjBWZTVJK0hYOVFFR0pZc0NlMXJmY0lHZXJ3UUhla09MdGlhdU5lWTha?=
 =?utf-8?B?d3VXTTVBT0xaNkpNeDhwY2RaWFE1dHRPS0FCd1pLSmdjV3h6eloybDlzOSsr?=
 =?utf-8?B?aThoS3hycmtxK29BK09EaE9VS1E2R1BLK3NtUlFXUnRXVTc2OHQyQUhNbldn?=
 =?utf-8?B?emNMOGhjeStiUXpFMzVLNTVNR25oaEltVkprMlFleUJGK0tIZ1lMQnQxM0tl?=
 =?utf-8?B?elUyQ3VJU0FtZmtDbnNMYWhldk8yQkp6aEl2MGFnaHczVjh3WWpzMHhxcTFi?=
 =?utf-8?B?VE0rWmlCM2FwL0lkVFoybFdsS21YeGsrSlFBR3EvdXh1TFpzU0JLMVF6ODJ5?=
 =?utf-8?B?WGFFaGUyUEhoNTVPK2lQQ0VWVmVWVEdUK2lqWDZlSWZlRytRRFBIUFhxVER1?=
 =?utf-8?B?QkJsdWI5WEs4NUJOOThmTEdhcFI2Z2dzUjREazdMTGhvQncrbnBXVmtBVGJC?=
 =?utf-8?B?V3lIaXQxa2tuU2NEMmp2SldVNmpNbzVPdlNvRVN1V2RrWDdMUkU4WDU2ZGZQ?=
 =?utf-8?B?ZkV1TGdTVlBQZk13YzhuWEVzb3l6M250MTdYRGNZUG90c1RIZmxWakxORDRM?=
 =?utf-8?B?YWM2QUpVRFpVNmFmOUhPM3VCWkZQd3JSNmVHc1ZxYWlUQ2NNL09MUy9najc4?=
 =?utf-8?B?WGtpaVFkS0dOdVpVcG45dGdwbGs2NG5VcklNOThXNjRTdldsaVJ6b1BUL3p6?=
 =?utf-8?B?a0tTVVF4SE9jN3UyTVp2VklVMHZ4aG9aL3BzS3VSOGZueVliNlZaTkZzdDRv?=
 =?utf-8?B?b3NPMWVwZVNFek1mY0hYd0VrR2VGZlcwbmE2MGlWTTZ4b3YvcEdLOGNaUnVJ?=
 =?utf-8?B?WDdiZGdQQkNJbmowTUpmQXFTOGJQOHdab01vaWdSQ1NvWVgxMWxoVG0yVVRF?=
 =?utf-8?B?MUNDZUl3dElMM0YwZ2FxQUFNTS9JRUJKK2VDT3ZEeDlDNmROQk5iNXYvQ3Iz?=
 =?utf-8?B?KzU0c0Z1cmtmSjJhM0o5YzlYMnhONFo4bFlkUllaVGpKQ25IQUZQZHpGMFFP?=
 =?utf-8?B?aVJkOVhIWnlBUUY4cjNaK0c4SGdtcGVXUzRsVGxhZnEvYTA1M0tNRjlCVXlY?=
 =?utf-8?B?MUdIVlV6UEV6SGpYQWU0elNvMWx1bThuUjgzTUJTazhQRDhCdHRiK0pUd2hG?=
 =?utf-8?B?dnFFd0xkWUY3UmlncG9SQmVDTHphTlF0STZxYUhxd0FMdlMzbW0xTHBMaG90?=
 =?utf-8?B?Y3hjZ05yYzNMZUFZSmdVZmRPUTI0MkZGNFlyYzc0YmplSlhhaitSSE1mc0hU?=
 =?utf-8?B?SUN2MERrakRBUHpMakIyOFQvdjExbVZvWGtiRjRRZUNublZjeWVLSmFSa0ZN?=
 =?utf-8?Q?wnAyODRCtZP/2coERzW7kWnQ23VaAHGp5+9OAsOJwOJDd?=
X-MS-Exchange-AntiSpam-MessageData-1: xxZQcLrKpFL0cA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6600c6ec-4bc9-49c6-8eb3-08df4f70eaa1
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB6411.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:04:10.8019 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GVhxztAiXR7QAzkavSysqOcvh0wQMrumXXbxbL8opE0qQqdsMJFHkQ/c8I7p1nwOCrNRvQ/ZoV96a5tWGyabwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8436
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Nov 24, 2026 at 10:58 PM JST, Alok Kumar wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> The GSP boot paths pass the device, chipset, BAR and vGPU state to the
> VRAM layout and GSP_INIT helpers as separate arguments. These values
> are already available in GspBootContext, and some are forwarded again
> to the WPR2 heap and VF topology helpers.
>
> Pass the boot context through these helpers so each can read the fields
> it needs. This simplifies the helper signatures and their call sites.
>
> No functional change is intended.
>
> Cc: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
