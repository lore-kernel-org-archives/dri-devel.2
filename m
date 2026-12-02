Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384E2606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VglSbDnf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A41AB10E0AE;
	Wed,  2 Dec 2026 04:27:56 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010059.outbound.protection.outlook.com [52.101.201.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF08410E0AE;
 Wed,  2 Dec 2026 04:27:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S64C5YaEr+7F/60TQ07ZNVG+MMkzvaT+C6L2BYSEDNATOCVyjszKr7tWFo1qg3etlL89xo7iXBv6GtUAk8sCt1wlPD6/llANoReo8KpP1R8rZy1tz1Heq35GHi4NGpWcDOXK9bcBC0MimwWSZxnQT/ZNls4xKFzSow8MrAhLvZGWud03kR7NW6elnRYTGUgAabl7Iiv8x5E4pt8VnIIgFCjjepMKuV0jFEbGIvOd7s5vsVTUF/XMUlHXqEJs6SDlDNrXDNyFdZTkcytfh8PyCdMEcM37pZkBqhO3UBwToLal5bTSQs4ssh5Csz8ml6G3QJx6x4Kee5Qaz7P8RNgdQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=45BkG5+1sfW5jqTqtxgWw78tBzDAE1fqwlD+BCrpLpk=;
 b=E4Gauc/gXTdyMLNzACG0IkVrqDBQai2nDT0DI6kCIi0YXOHf1xRroMSBLQf/fk9AZc7AFZutdfVHFpcDEQQohXuwhvydg/nh0KuvrW7VsozYC10bmJA0/QMebiChMdmdhoE2oN781o0aoHfuY2Aes1tRO06YbtHZE7D84qZFATMYvdFgBWgZwVRzorAOiWL+QfanKZUhU087rC+BY7+8T0wYfgbwhSQU/hq4J7uEHLUVR0wR6zo/M6qtaUBBzC3Fcu8nfGtVGnzUlhjDMrzvAQiEkgBXvE0DuCYfuAVY8bCr/6Av25w69NM0iNE5eQgmhruldyXG4pCMcgBGMcxJFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=45BkG5+1sfW5jqTqtxgWw78tBzDAE1fqwlD+BCrpLpk=;
 b=VglSbDnfam5XOtpEAwNigFmDuubmHhIo4ihgqR6Qsa02UWUTeDr3/D196xAN/FMohyu4MfZomy7vnALOn1VGI7SG/DF12+CCgpjX1P2x5R0N0s33vIY0GbAr54JDfTyl4aYk8mdLURg0A+zPUddHP/C7M7IL/Wt5QvrAgIZ9j0fouCVXmp4rR1SZsWXMlN1J/cYM+K/ohmGih3mlRFvHm+187unpEutfuVqUxn5jqRI3A2a8pOb6CvAZbzT5gwopUw3kB9FdnUvkNRaFCLWju5mCAk1mpVVt/je5S6Td82NPShHedrD/j1suY5sw7yCMeFnbwsl/M+gxWRNfSVOiaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by CHBPR12MB435029.namprd12.prod.outlook.com
 (2603:10b6:610:33e::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 04:27:46 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:27:46 +0000
Date: Wed, 2 Dec 2026 15:27:41 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Nitin Gote <nitin.r.gote@intel.com>, intel-xe@lists.freedesktop.org, 
 Stanislav Kinsburskii <skinsburskii@gmail.com>,
 Leon Romanovsky <leon@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>,
 Matthew Brost <matthew.brost@intel.com>, 
 Thomas Hellstrom <thomas.hellstrom@linux.intel.com>, linux-mm@kvack.org,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] mm/hmm: fix premature -EBUSY in
 hmm_range_fault_unlocked_timeout()
Message-ID: <aw-dmlDp5pPdoMeT@nvdebian.thelocal>
References: <20261130143148.2164561-2-nitin.r.gote@intel.com>
 <20261201140715.GG1856591@ziepe.ca>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201140715.GG1856591@ziepe.ca>
X-ClientProxiedBy: SY5P282CA0078.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:201::18) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|CHBPR12MB435029:EE_
X-MS-Office365-Filtering-Correlation-Id: a365a722-750a-4ae9-1392-08df502c9d5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|1800799024|23010399003|5023799004|4143699003|11063799006|261009223027099003|18002099003|22082099003|261021121427099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: gX8mvTI2XIiG/VeMaglkaL5IQdMLwp9FCQenh3KolLz/GfqvuAR9+Aj/pPeqLLGX4fsGXZq3ks5x2v7NFQ1Av4KnAWLi0jZF1efZLN1qTYo0L1RMdTkzY9e4Oy2aojrfKs/gjih0P1PEwrXmBY6BjKQaIUfrFvaehGQB6el9gm3a/B91SqmI3ZHS3sA+jMPnWyuboTupEsEzgl6HL9rBXCmG5tj9T97Yz7lLkVL7FZVXyymMUCTbFDd2r3aIChM1VfsPJryewM3inKS66vOFGS8wUmBtz9MkSI/UAzbz9ZvxpDEBPw9Vko1q/D00RG/ZOL3K+FD9qBsoSuV7N48YNvJDmlVwUe5cMVcjuyUXGLKpeNCjdgXaDSw066SPzWG7qCc3Me8BlUOOVvVl5oiNFrD4oBJHkWBHS61Ub/6XZmjJkzpog+dPxZkNJtNwb8zQkq8kbJGxncGQRyRJWCqQ/UOGkHXwnsjMpfQFrKZgy7Ss59N9ntVuaeek5P9xazQlONgXHRKuU41nV9TjXAU77i128b9dEe3kQFL9NZhsRW3PI01nVQH7MpwS8MOkvkT2pJksyXi187yhhUuW7SPKh7SUUfDSDfCUcI1aUmrQo4qCZx7wCnqyeBV8Hpl8FL5AODqqRoa3oere5vA0vh/97S3XKs3ulJ7NE06jwGf8R9s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(5023799004)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hcIbFUaoWj1LbXlqQ7QWsBljvAUXl3BU60jokgE7DL3sfHpcZT2a29vfqSA9?=
 =?us-ascii?Q?N98L/unJGAL+4Uq0IomJivPieI2hooD3c7AhCUjuYLSnH5qYdNO3VnlTEPu4?=
 =?us-ascii?Q?oenTfSCPNPocmXrMFN56rxqhDgxUXtio6Xu3+jb7yzZAwjinyHrkuk/226Gf?=
 =?us-ascii?Q?U29LacF+4QZf9OfUY9OkSgXY8sgKBViAKyeiQZgdFUEOrm5DIDcSalfp4Nzh?=
 =?us-ascii?Q?YAP+FnQoAYhnSDv+g1auYN1Flb9KE0WQXE3cDhevGRFZr2UyxxB+FwObZmTX?=
 =?us-ascii?Q?5mouyC9dpOV4TXJJFYK+eRU6P8S9l+M289aaTQ6pg9qbdreMeEFFb+wawjAE?=
 =?us-ascii?Q?pBm8kj4fc0mPU5kd2riUEDB7IvydLfWedGsZA5UEk3VLmugt2I4Csq9bX6Q9?=
 =?us-ascii?Q?G2G2UKBXSnKVj7tplBT+cHt5nsUc5UfUPitw+sz9g465kNHbEOZejFUCzOJS?=
 =?us-ascii?Q?BmMdYIkpPqTlE6yEt8TdqSp4B2B5osvRt2aDphaVdXciT4atGMtEggY91MGy?=
 =?us-ascii?Q?DeNCXaSlW2Oj3GmJgAqbwP6OVOiUQwAA38vheYkOZkoDQ6LmuiaV5yBW94Uh?=
 =?us-ascii?Q?kf2Z84+Rk1+9EedwLtlSOLp+WJmIIusXtJzcHKbAg7NGGS2x4a7NyPtV+NUw?=
 =?us-ascii?Q?5kWg++ump92q1B3RkZA9UXa63jESBejT44/KufvgtSC+OwJbB43K3cv2OvZH?=
 =?us-ascii?Q?UiZHUzwrpyE//fMd04D3lgJoskzJxI3p7a58OY0siZdnsVFI+P0XTal/+r1k?=
 =?us-ascii?Q?fcxyUBTSglu3XB3DK9/q7y28yxgjXTTBO+oyo+gmbVT0tgJeZ4+QEn9BOxCz?=
 =?us-ascii?Q?e8SZVrEa9BP/NrqcOhY0zwU7nPK+gBBtFfxPWxTUp1wEZAVhdovBgwpLtXnO?=
 =?us-ascii?Q?+S946YfXu+AD1Ivx4kcVms6LflkQiV/b4sOS0y32m+d2BP4IYK49focvvoOO?=
 =?us-ascii?Q?BmEh2XDfyMdxO5bif8IXY/EGq2eMyvdqMQuyin4MxYKYEXG2U3gYU6974YBy?=
 =?us-ascii?Q?O2XnOcDF+4sOcp1sXP6+44Lul/Egx3DXIv8D7vEU62bx0CIWLYPj7AhrOhX7?=
 =?us-ascii?Q?uDOHb9LoynpTw7K7urJp1zmWi1pH9+7BxQny1o5uewwIYTzIHamhNtJhNw8P?=
 =?us-ascii?Q?D5claHW1mF+vfpLnvP1oFvnYKd81MR5jGeorP8RiZtrnGpRuPvIOElVFr7/v?=
 =?us-ascii?Q?PsIKx9SvRJ7UN3tWaOAwu2mIgSo0gxmWlal9M8cfEMMg1vQXsU4ifm4EN0Qs?=
 =?us-ascii?Q?Vf9eKayxW6x09PP6jr5qlPMsNu0BPIs4hXEI/IiyBEwW7RxxIwiHd4l+0CVM?=
 =?us-ascii?Q?fW0gmASq9EC0AjcE0i17bHlSy8ijkXSrnWwSFVd9dFhRn6ew1Qq+HMRrmVKs?=
 =?us-ascii?Q?q9LSWVjxahO5r6dTxmO6UUnvOwfojIskuZ/FUH+GG4trWHs/dEMk6KCBGCua?=
 =?us-ascii?Q?QCuiDdwRdgQaQ05xJNfxxuFoxqZs7Zgca9uj7C61lE94wGkyUtQ868IwGdlI?=
 =?us-ascii?Q?9m4ADz4ClS1th99lgdoxtGm+FrdKh6KHeAvX5KTYFdJLFxKNqUbR63EUh5K4?=
 =?us-ascii?Q?aMwUbLnzedzq5y0bn2qEJpfsZyYj4/07+yXaAchgo+iDC044/MqmacQ4RnJn?=
 =?us-ascii?Q?lij8vvjCxAl+PbcnQghxRAbOs4xaLHjzh4b5grUgaP2IXe/Q3ookzNC8c5Cv?=
 =?us-ascii?Q?K7nkXSQpj4HWf+nL7Ez6ZwOX0wUxYzIYJZMj13mXbfRWb+uXPnfCt5Xm4cRf?=
 =?us-ascii?Q?5vHaf9Bpvw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a365a722-750a-4ae9-1392-08df502c9d5d
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:27:45.9511 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p1AJNb6qd1avyJjeJXKGItbw3Rm14utpqfAQ7TJyHKB8vlm32LjkHKZvMq+mChiGMHEs+lzLGwRltZdqYljFBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB435029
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 at 01:07 +1100, Jason Gunthorpe <jgg@ziepe.ca> wrote...
> On Mon, Nov 30, 2026 at 08:01:49PM +0530, Nitin Gote wrote:
> > hmm_range_fault_unlocked_timeout() starts its retry deadline before
> > mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
> > before calling hmm_range_fault_locked(). Both calls can sleep for a
> > long time if another thread is invalidating or holds mmap_lock for
> > write. Today, if that sleep is longer than the timeout, we return
> > -EBUSY without even trying the fault, although nothing invalidated
> > our range.
> > 
> > The open-coded loops that the helper replaced only checked the
> > deadline after hmm_range_fault() had actually returned -EBUSY,
> > so lock waits never consumed the retry budget.
> > 
> > This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
> > one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
> > notifier waits for a hung job to time out. Another thread repinning
> > its own userptr waits behind it for more than
> > HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -EBUSY:
> > 
> >   xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
> >   xe/xe_ioctl-CRITICAL: error: -16 != 0
> > 
> > Keep the retry timeout, but check it only when hmm_range_fault_locked()
> > returns -EBUSY with mmap_lock still held, i.e. on a real invalidation
> > collision. This restores the behaviour callers had before the
> > conversion, and keeps the deadline reset when a fault drops mmap_lock.
> > 
> > Assisted-by: LLM

I don't think these are required anymore but I guess Andrew will remove it.
Otherwise seems reasonable:

Reviewed-by: Alistair Popple <apopple@nvidia.com>

> > Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
> > Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
> > Cc: Stanislav Kinsburskii <skinsburskii@gmail.com>
> > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> > Cc: Leon Romanovsky <leon@kernel.org>
> > Cc: Andrew Morton <akpm@linux-foundation.org>
> > Cc: Matthew Brost <matthew.brost@intel.com>
> > Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
> > Cc: linux-mm@kvack.org
> > Cc: dri-devel@lists.freedesktop.org
> > Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
> > ---
> >  mm/hmm.c | 12 ++++++------
> >  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
> 
> Jason
> 
