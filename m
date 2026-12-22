Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99730606A68A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mQxmdgZG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04FD910E4C0;
	Tue, 22 Dec 2026 14:28:55 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010036.outbound.protection.outlook.com [52.101.61.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66A9C10E4C0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:28:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JyjCX/QoC2Fz9e5FHAh6vu1oJ+E9Ughguz99Swxk5c70YFq2CrsXjxcBTETMIP2OVnSaBwA/HIuT5b6/vVVwMMDzY3QPvAXn5sGrzjtAyegywyBgZB9rhohe1sq9bQjLyLZ9G43zDLH9j31Bce0IN91O9YO17jBKEWRjGucBZtrsD4VHwl0+RuLDpsrD6T7PXKA9kOzhMZ5Yvncta80SFFptvjJjHWrX2G0qcUsx12xGjfQmiay1cIPRSxBnSNcvrDoa58paBdnp9WUhtw/HijokmiY9GGuK1dqH4Bwnmh7D/bOHS63z/hVif04nDS+TUKgRld8bZPUlxoI/g4Kqwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UU4udvPGs3k9RMHDgzJJbKvRR5hGDdJ5wjsM3HJSEN4=;
 b=Zge2/mR0jdslVVPsvLFMXOxg9ZQ6SJoyyrfsyUtLWwyMjCGhZYdkunyeFvBZoeIPfy2JqusYct3mcHXsbyZv9gvZ4/apkUtBR9XYxK7tkpbcDy5xCmHHDTxzKtJKajbeiVEWvH23wU+jJW5FwCVJhCtlV1I4GIaV9/IDSfi03Ne4XxNRNENzSWvHL/BhLD/83BvafQgpM+EoTKFj6Kab6zr6ny85AEaRYnyaaV/zy7W1zhmUdYLGuM3ciUSDM5VjEJ9TpHI7v4sfzxcL+GdYc2KgYaxDSF5AjpUmel95zW+FzokS6VPqZO1Q6Xx1uXk42Zbo1kiuClTxp75BkvqyoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UU4udvPGs3k9RMHDgzJJbKvRR5hGDdJ5wjsM3HJSEN4=;
 b=mQxmdgZGEwOvwNNsUScHW7VDtf9yGxBUA6O1gWZuTZvitDHZgP/bkTLuIpao8xta7lxV0OL1VLwlTXD7gf7tcFDafYPSH5qb8oBScofHfLW5JJ2QmqZAnADwP1D19H6cPV2piRgi3LorKNkMjYAjO5G0OKl0Y2H8RUFNBuBZYNwaTyz+l6/1CLLsUMzU/W1eSo95xE6O4QkLJLEyq7ULaU4OINOAiZX21AEIxrdmpn7MY4lfzYUnBp6ew+F9MCqZDCvSQyQssnZuVwET4dzd5nh+DhKclcMOITlIsChiAVDGZixPLOBRaLh/BYYGnjdrLmfb6BVtXNe/1PO+p9XPKA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8996.namprd12.prod.outlook.com (2603:10b6:610:170::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 14:28:38 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 14:28:38 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 23:28:35 +0900
Message-Id: <DNRBZCQDDPDP.8TZW3D0LM7IP@nvidia.com>
To: "Peder Bergan via B4 Relay" <devnull+peder.bergan.gmail.com@kernel.org>,
 "Eliot Courtney" <ecourtney@nvidia.com>
Cc: <peder.bergan@gmail.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Gary Guo" <gary@garyguo.net>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] gpu: nova-core: mm: prepare one path per leaf page table
From: "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261218-perf-nova-pt-prepare-v1-1-9802a38b1cc1@gmail.com>
In-Reply-To: <20261218-perf-nova-pt-prepare-v1-1-9802a38b1cc1@gmail.com>
X-ClientProxiedBy: TYZPR01CA0006.apcprd01.prod.exchangelabs.com
 (2603:1096:400:361::19) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8996:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d0048a1-239e-48c2-2c55-08df6037de9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|10070799003|11063799006|56012099006|6133799003|18002099003|22082099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261022113327099003|261021121427099003|261022105027099003|261022115727099003|261026121527099003|261102123227099003|261009223027099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info: C/vXkF5JReh2azrcmD2uypaP1WR6lAP1XnZ/Pl0sxcPSll6RYRDpDtlkSCX38ydmk+d0VJrQH0K/J1vBhIcXaHd/Ahd5pSTOJPDx0SvdctydTs57vRLBuT0pfU/vNTx53XNlrfFWysu80eHulKDNPhsaq6N/l6+61LL6v4w86weKKnIZK0nKnN+hIYGqVOlzjqC7U+7jOyPoteIUGXlBgHunkrbMnmA9OPa98i+zVPhnZyhMpNJ2LwIKLmb1I2l6MqJnDbe9OoJamukExz4c/Q8BaZah8hNwJ17dJ6gtkLQc1asTa2dFkI2vMbToeVpHGz8XbxtvyzlBp6+eqn5AMxIXbNJ/VlBDd1O/PzwEOwUZH17pFXhpfzLAWvs4t5x27cDMT4RuLda92coV5vATjmDU78IPKZLt6ZdzAqfQciCpFMVEgUMKEAM+naWqYxF7TdLCVpKWdiYyDvhSK+uyLBQYFel/F5FHJGujKAXfdTxxM/XG1TDB10tgRdXOonF5x/jIRCY8UW+8ezhx80ZJn0Vo+0NgE3v1C5K2nr2FYH0WccsqRV6sd0W1aPLsVadqoZYMMTspeDRD73eWonxLQkxQ1rMnuVRbsKVhYLTOVx+mO9q1j11P0T2ujqGyjuytnViESRdj1rWrf77N0DKUtRI/6Aer6SfikpE9MnSMquQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10070799003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261022113327099003)(261021121427099003)(261022105027099003)(261022115727099003)(261026121527099003)(261102123227099003)(261009223027099003)(261021130227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c1U2YThsTUhIcHE3eDg2L25kejEveGdHSGQrUnlXQWJ5R0d1WkNlT29md0s1?=
 =?utf-8?B?bGVUQXJ0NEx2cUFZWDR1TS9hMWs3bzNvQlN3WE5YRko0TGRKVXViRlRZbzUr?=
 =?utf-8?B?NGJkdGJkbUd0Q0Zwd0cyLzRQYXM2TTFGZzdFU1VZOGJNbE1WeTNpZ2kwZy9y?=
 =?utf-8?B?WHQvUlY3eFQram9PVDlCdFZBa3lLeTdPQWw5WTRxUDYydzZSaEZzREV4aU1U?=
 =?utf-8?B?K1VaSGRGU3BZSXg4NlZLZDE3ZHkvbG1QcUpGcXdkTitHVGJabnFKZE1LeG9n?=
 =?utf-8?B?SCs5bFJtWDY1UnNYTkVHNThhOW1Gb2ZWUkpFK08wSjFtbE1uMllVQXFLZERE?=
 =?utf-8?B?Y2Nucm9zVHRzMnNVTUtNdzJtZUJjUmtjRWI3WHVGd2ZhTlZ5RTNNSXorQ2hu?=
 =?utf-8?B?Sk5DSkw4L0JZbE5WalRNREhjNVRZajRoVnVoSVRwVXNGNDM5djZJeUtCam1L?=
 =?utf-8?B?N1BoWElNOUFnOTUxemgzamFhTzd5aTlDZHZxWjdFcE8xTXlyT1h6ckVta2Zl?=
 =?utf-8?B?a0gyQXFIV1VSNVo1dE5lQWk0RTYwQ25KV0F3TmR0SFVCZXE4TFJHQmZZV2pZ?=
 =?utf-8?B?VlVMTTBzREQ0dWg4Z3pySjk3NXIzZjNuODRLQmZjN05yTWRSdHdWZ2Q5VEJE?=
 =?utf-8?B?OHg5UWM4V3RwTjczdzltME1iVjJHcDgyOUdBaExzSjRnMTFxY1dseGdNc01Z?=
 =?utf-8?B?TUlDMTE3WlBqdWd6alJ1ZXQvVlk4OHVNUnZLR1NkdTJERW5PZ0UvcE1lV2tE?=
 =?utf-8?B?cEcwTEVJdXdYZ2NpRTNzYi8rdlQzMDZ3Tkp2Sm1sc1BOeUtnS0dyUmFicll4?=
 =?utf-8?B?WGVQUEFzWHVNMzNzMXNHanRPcVlGVm80TmpZOUtXMFUwSTNYanEzbk9lL2RO?=
 =?utf-8?B?NERBVHNwNTdPRWg4MmNpNXBNdEV0R2RVS2dleTdUalZCUHBTWGU3NHFwSmNG?=
 =?utf-8?B?SHJvYkZEQ1NVc0RvdW1qalZaWC9UbTRtbnU4KzVmTVVnRm45c1hUVXZONk1Y?=
 =?utf-8?B?aXR2dzFManRPS0ptSTRPM2JjNklqWjRGVzlnUzNLT3R4S1pPRk9GYm5MajRG?=
 =?utf-8?B?Q1dnYTF4WkxmblV6MjdNc0tLMU5RVXE1cmx0V2JrS3V4UlQzV3dycStpN3RP?=
 =?utf-8?B?dlAwSmhoQlR6UVFjS2pVRUdKa0NGUzhzeENLSXVOak9OdE5sbS9WVnIweVpm?=
 =?utf-8?B?Mkp2SnRFSmpVUmJDTldiaEZLM3VzbEV1cHlVbmdQdE5xa3V4SzE2bU1VaXZ6?=
 =?utf-8?B?YXBHY2lOS3ljV1JkYkZHTnhsTDhWZHY4eCtaMTJ5SUZYcXBrUWVvVnFlRnlC?=
 =?utf-8?B?bWRCNGRCUUUyRG1KWW1qZldCYSt0V0NzaW5EVDRzeUVySzZxbzdNZFQ1WG1N?=
 =?utf-8?B?bGtqeDNMdG9nK2wwY0x6YlRXU201aWV4Q2JINmtsNFB1YXVsNUUvbUZON0ps?=
 =?utf-8?B?Mnp4azlxNjlwUEtacmh6WlZGSWE1SDNQR3JyRGJPWlgxRkxkZFRFU21tVUJp?=
 =?utf-8?B?T3ZIY2tlMXE0S1BRRmc3LzJoM3M3eWdNUEhmK1ErcVdCSjFCZWF4OXFkZi9v?=
 =?utf-8?B?YnN4emFreUhaK2I3V3V4Vnh6Sm8rQm03SXNxdkRoT01La05TaUdjbXoyUTZU?=
 =?utf-8?B?b0NMT0hvVkFHS0dFTGI4a0VjUkpQU0pWUEpnbmZOMVBtMG1FRGJBT1B1a0kr?=
 =?utf-8?B?dDhGdU9xMTJxTWtiVDZxQUpEMnpSUVNVTjEzdU9sNTNQU2lWamIwYmlLeUtB?=
 =?utf-8?B?NnB3elR0NzVQV3gxVWZ5cWRpN2YvaXZUUlFma1NhT2NxYUU1NnRSdXRsekJ6?=
 =?utf-8?B?akY2QmdEckQzZWd4bFRLNHJhRmVydlNNQ0hzNW5wdnVuT25xMHVock15Tlhv?=
 =?utf-8?B?NUpCRThMZnNhMzJKT0lhTEVsREFZalBOVDdVUm1vZ2wxcnRZb0NJeGdXQmpK?=
 =?utf-8?B?ck9ZT0d2MGtQQ2k2ZFRRcDUxRlRMaVZKOTd0WkdKZW4zNHJUTVN0TmZZRXJ1?=
 =?utf-8?B?NXNKTEpJUGMvYzBDYThNdGxzNTJLMDQycStBQy9IbzFPNnBXS1pmbjdaYmxB?=
 =?utf-8?B?QU1EWDVNQ2ZZUmQ0VEdSdVFWb3ZINHcyMlYzRlFwdWlCcFpJTS9iWXcrOHV5?=
 =?utf-8?B?Q1FKVGx3OEQ0ajRIcC9yRG5wQzBKSWkzWXp2R1o5dE1IT2wvVW9xcjExQ1d5?=
 =?utf-8?B?SjdZVXIzRTQxSVYrTG9ZMjVZVTRLREZ3S0psTHZKcjMvby9RdmtHRGdOM3Fq?=
 =?utf-8?B?Y3FLMlBpK2oxUm1hU0R6d2w0cTBZV2N5TlNteVpURlN4ZytWK2ZTTnljbUJ6?=
 =?utf-8?B?cnZQZlNsdjJsRExtNER6bkJadmw2MWZ5WDlZUDZEbWltVjRlOXBxdmJONGMx?=
 =?utf-8?Q?oNECGabddZxAvEEpmjHX83O6SeZ11lsKbkVLUdd59v0Jv?=
X-MS-Exchange-AntiSpam-MessageData-1: ka0yxB/YwBScqA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d0048a1-239e-48c2-2c55-08df6037de9d
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:28:38.7108 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6CVJsJZ+Tlam6Nq4bIcJGjX9Fy3diOkg1UnAwJqNQ4uSt30m8gl0caSPiK9eysN/IXFXNYqOdkXNyAbpXFM/ng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8996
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 19, 2026 at 4:58 AM JST, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
>
> Preparing a mapping walks the page directory hierarchy for each
> virtual page. Each walk takes the PRAMIN lock and reads the directory
> entries, even when the previous page used the same path.

Wow, that's pretty bad, means we are taking the PRAMIN lock up to 512
times more than necessary in the worst case.

>
> All PTEs in a leaf table share the same directory entries. Prepare
> the path for the first page in the range and advance to the next
> leaf boundary after each call. This also covers ranges that start
> partway through a table.
>
> For the 16 KiB block in the BAR1 self-test, mapping within one leaf
> reduces calls to ensure_single_pte_path() from four to one (75%).
> For a 2 MiB mapping aligned to a leaf boundary, the count drops from
> 512 to one (99.8%). Missing directories still trigger retries within
> each call.
>
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
> I built nova-core with and without CONFIG_NOVA_CORE_SELFTESTS and
> compared the old and new traversal loops in a standalone Rust test.
> I haven't tested this on hardware.

Normally we'd reject contributions that are not properly tested, but the
issue is bad enough that I'm willing to overlook that for this patch...
if you are willing to fix it the correct way (see below).

>
> OpenAI Codex assisted with coding and testing.
> ---
>  drivers/gpu/nova-core/mm/pagetable/map.rs | 17 ++++++++++-------
>  drivers/gpu/nova-core/mm/vmm.rs           |  4 ++--
>  2 files changed, 12 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/mm/pagetable/map.rs b/drivers/gpu/nova=
-core/mm/pagetable/map.rs
> index 3a2a96ab40b8cb..b3a1ad2f310b7a 100644
> --- a/drivers/gpu/nova-core/mm/pagetable/map.rs
> +++ b/drivers/gpu/nova-core/mm/pagetable/map.rs
> @@ -160,8 +160,7 @@ fn ensure_single_pte_path(
> =20
>      /// Prepare page table resources for mapping `num_pages` pages start=
ing at `vfn_start`.
>      ///
> -    /// Reserves capacity in `page_table_allocs`, then walks the hierarc=
hy
> -    /// per-VFN to prepare pages for all missing PDEs.
> +    /// Reserves capacity in `page_table_allocs`, then prepares pages fo=
r missing PDEs.
>      pub(super) fn prepare_map(
>          &self,
>          mm: &GpuMm<'_>,
> @@ -175,11 +174,15 @@ pub(super) fn prepare_map(
>          let pt_upper_bound =3D M::pt_pages_upper_bound(num_pages);
>          page_table_allocs.reserve(pt_upper_bound, GFP_KERNEL)?;
> =20
> -        // Walk the hierarchy per-VFN to prepare pages for all missing P=
DEs.
> -        for i in 0..num_pages {
> -            let i_u64: u64 =3D i.into_safe_cast();
> -            let vfn =3D Vfn::new(vfn_start.raw() + i_u64);
> -            self.ensure_single_pte_path(mm, vfn, pt_pages)?;
> +        // All PTEs in a leaf table share the same PDEs. Walk once per t=
able,
> +        // accounting for a range that starts partway through the first =
one.
> +        let entries: u64 =3D M::entries_per_page(M::PTE_LEVEL).into_safe=
_cast();
> +        let num_pages: u64 =3D num_pages.into_safe_cast();
> +        let mut vfn =3D vfn_start.raw();
> +        let end =3D vfn + num_pages;
> +        while vfn < end {
> +            self.ensure_single_pte_path(mm, Vfn::new(vfn), pt_pages)?;
> +            vfn +=3D entries - vfn % entries;

That's an immediate fix for the very problem described in the commit
log. Typical of LLM work, but I have a few issues with it.

First it looks like C code translated to Rust using a thesaurus, with
mutable variables and all. We could do better with e.g. a range and
`step_by`.

`ensure_single_pte_path` is poorly named and poorly designed: by taking
a `Vfn`, it invites callers to do exactly what the original code was
doing. If we can change its argument from a `Vfn` to a type that
describes a page table leaf (by e.g. stripping the last bits of the
`Vfn`), we make that mistake impossible to express in the first place.

Also, this is not the only place suffering from this problem:
`install_mappings` and `invalidate_ptes` repeat the same wasteful page
table walk once per page instead of once per leaf. I'd like a fix that
addresses these as well.

So I think this will require something like a page table leaf iterator
type, created from a `Vfn` and a number of pages by an associated
function of `MmuConfig`, that returns a PDE leaf and the range of
consecutive entries covered. IIUC this should cover all 3 uses described
above.

I also know that Eliot was working on the MM code, not sure if he also
caught this issue and had ideas for how to fix it; in any case, I'd like
to hear from him on that too. But feel free to explore the idea I
proposed above if you have the time and tokens.
