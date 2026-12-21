Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC30606B9AB
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iiBbusyg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E5E110F8F0;
	Mon, 21 Dec 2026 17:39:20 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011055.outbound.protection.outlook.com [52.101.62.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B59B10F8EE
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:39:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WmD6kEqZHl1crIBOrUBu+rJP1NQKNT9TcSOrWUQX95hoqjrvm7KmzBYw3M7w/PiluiEWd55FFR6vYqT6+kCuU6D347Ms8Iy7KGEVsLhnUr3/7HOl+amHDZAOvC5tC3Ax3oPEwAXaFDbzLaVtbam4cQqMJI6lvzWyQnTgprvMEDDRXQgV7rjMvnyTSwQpCgjZSgo+ExXstLI5gX7qhP2BhpF1QEaOHIG25wy5U6yV9g66TFDyEjIE2xfcErz0Db4f8QBCoMJHxPDbNI+/EoW8PdO6216KL4OPWRLD7b3nc7jbY9zGKZHhCO9oDJeqlkobP4sbh8Y0Ooge137UI7+NYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mMR4r8nIsJ9s5ErS6JTWHpW1v2PxYJ9OuezEYhfHYbQ=;
 b=J1dw2keitcvxjS1EbLG0ei/XNjNn1esXfEJWwO+1X4xpP15ectqHPO1PJKCXr8h8wV8ctbPCnGTfYfs3je46q/zj+KNo41HiOYHN4pVC/hwlO0u+tUgDZcG2eS39YQsk91nCFGC2bs3vIR3qS4jf8/VYgaU04pQnJi/20myjdQiAfSd5Fz4x7eiilpdifWAR+A/USFEyfUudb2eL4yDragWmZekXtE82LvOm4veUf5guAnIFksybxbAYQ39fprql9b/aXzxrQdF0y3W7LDZHjviA4GTqzzC2XnQqpKvh+JcziZjepWGUixzyYBULO51c5e00Fma7PwPPJUuTbgmxww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mMR4r8nIsJ9s5ErS6JTWHpW1v2PxYJ9OuezEYhfHYbQ=;
 b=iiBbusygsDn3/9Awq9ly3M3fHqfWxp79+b1coPIvdrFsUwItXiaYeTdqS7hy7eaOHxE6s1hcKyKFjTyvYDDusdoAPTkT1QdiHk6RcQ/7AMWO45qCIHQLt8SpeymAY2ScTqZNLHZqlytSuYzlP67Uv43slFOROymb/QO6fWIOCE3lN40eE5Bcu6ufzDKJhuxGzCYcyiWYUiBjadgnB4W9v7N5emOMs/1xq/piI+ze+/aszZ7D0MgpcyBe5ggwdkgD4PO1+QbSqEbMey4QUzJqv7zyPdrxYo4wFafbsw5Nlhzk2IHu1ADpSVX+lpXnPwJ3VHkQn8k2TRP43vsUTDdlrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV0PR12MB193244.namprd12.prod.outlook.com
 (2603:10b6:408:3f0::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 17:39:06 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:39:06 +0000
Date: Mon, 21 Dec 2026 13:39:04 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: Ding Feng <dingf3ng@gmail.com>, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Yiming Qian <yimingqian591@gmail.com>,
 Keenan Dong <keenanat2000@gmail.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 linux-mm@kvack.org, dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
Subject: Re: [PATCH v3] mm/gup: check write access in memfd_pin_folios()
Message-ID: <20261221173904.GH130723@nvidia.com>
References: <20261216181137.9736-1-dingf3ng@gmail.com>
 <sashiko-outbox-275876@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-275876@kernel.org>
X-ClientProxiedBy: YT4PR01CA0469.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d6::7) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV0PR12MB193244:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e60808f-6b3e-4683-74fd-08df5f894f5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|261102123227099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: LzHQvUKAwAVTyJhfdSvY3YlXdCul2apfM/Jb1PleGxId4c4jt+2FPHczxZE3uSIvf4sUe4DlhAUYNLn7Jwaet7HWIHwfO1cLLo7UBxrgnErqsfjc5m48JPHYuPVy1/fS6Hw6eglIPTcaAGCMgDOJATAeL25mj7PWsNa+903tFqYbvZDjRdPX0C1GimnRn2F5W6yJc3Gen6p9rRnqZHbvRFlYPyywdb83eGvPWpWW91szpji9CTqPetNBBrNwDD5e1ffpnw8kQVPEAXD3MTRpVeaJKShUAQleF8hgUSEKmqR9AbHLplskkZq9RJFq/HZ1Kv7//nKLa/SE7+OtwnwIFDUsUI3ssS3+PaW5P3E29id30mLjFsq+hwD/1B+g1MqrybzDTeKdw1EYwXjvmA+jeh9nJYruxbgVjh3iQq7JBeV8T5as62uLljt8nOO4PFR63KrJZT9ZwQ7ZXHdVlq5YqTr9iYMf15gmRU/KOiT02jBFFGDUaQ7xKACA0aZvOIOz3pSa2Rm0/W9+12MbQphttoHJqSc+wsz//gGd1zc03HtG+IFKoiZvnr36bE2FJkGP/+bYi5v9bj4jwxf7gPW78uU6S0lUAOJQHMTn7E41MIjCUmNWCn8eEKghi4pVR8zO4URgV2H/TLfSEqEPWcyrQDsKiVyhp40oxqqBGJ4vfxQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHBPR12MB731189.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DTif7z1vt5cosJP/iRsZ8d3HPSfhEqkohFGYwdTHRrPy7SQ6PFPRz8l7Ahi9?=
 =?us-ascii?Q?MnCqIHTs0+rmsCUyTLe+NRixXc0+yJ7MT29ghFa30RTdDsBdm1VPJch9TXgL?=
 =?us-ascii?Q?/AENA4B8c62YkVBaEQvynFkfrZskNaaSRkxsOo6hTLXUGMxc0vQByx0+o/BD?=
 =?us-ascii?Q?81xuyXi+NeUQyB2Rk6hCRrTKtB2btR9u2oArVqutHxztQd1X1CC6dogdC0Hp?=
 =?us-ascii?Q?5g52YLUXB7iitcOxFELTB6e0tFLkU0zVUWgO/KPSdxqO6Q9MGdl0MFxkVRzz?=
 =?us-ascii?Q?NYlrwF/JkPY2Rm0d93zt8cJiN+7gYUGzoqzV/Zbg77vPgqJC9tmnCsvIBkEs?=
 =?us-ascii?Q?wVLlj4nag6BM3OvWrQtC3IejBLaJ7CzmAmxLORsm+Vhv9ibq0O8RCZsMobOn?=
 =?us-ascii?Q?LFeklUyhaEu1qQMBqG+PFYTWxYph2+Hy6J2C5a4u7ijkRNPE9V6PP91E9RjM?=
 =?us-ascii?Q?JfTqNaeTfIkjF2OnkrEm3iujd9BJDyKhbBqtYaM8MLna1XzOfNgGZiGXtPkk?=
 =?us-ascii?Q?ggzsNlh/VMNNZZaWK+ydB4dsGDLdzFlsPqc06JaSwm2EdEn2+EYbHaO/4WLp?=
 =?us-ascii?Q?DjIqgpDMyRdxE1ObNg3M5I2V212zrjiVjr2mB4HYWsXVMCUXIutDSkN5z+s1?=
 =?us-ascii?Q?Z9dzBnBmmRL3blPSD4g4rnDS6/r6Ra0Tq2wJLKTRZOQAcbrlF46DwFdfUD9u?=
 =?us-ascii?Q?5trQR3FpPrLLu+2GN9+0gZiEOhWJPqrFWMqWPVUQrlnPgpVkwGyb10K/+F7c?=
 =?us-ascii?Q?/U93kWhCbam9WeCD8G6cJOhzR1yBkS0sbPM4+V80QBbv1YgM/JDjxrTjZ3zA?=
 =?us-ascii?Q?btGqwB6Wi4vjO3DB6tpO/BEsooGvdkKg0C7PzwJ/EjLjrvChmEqK1bnUQTrq?=
 =?us-ascii?Q?shbrETViaBAC6vOM1I7fhoDlq4xOeMoIid1QDIdwe1GFGethlbXU5gsVopc1?=
 =?us-ascii?Q?UmNrde9BZMgFFVu4j9X/cEm1vZ3dQKvyNueaoeXhRKAC6MljJSrIijSbiBXY?=
 =?us-ascii?Q?Asn3sD7Z9CRRhHlxyxxEM+SC/Y4ymB5CjBpKsjl1lSh1mdXdfQmzF/Nq2Jtf?=
 =?us-ascii?Q?wsw46BKqfmY0YkdNJYEETmWLivI+HXDqgF3DTOa5YcVokOtr0PGY2bjwbgqJ?=
 =?us-ascii?Q?hFZn09BUk0vX+YxqRHV59japNsmvAMDp1BecXtYjHB7fNCcBkmzJ2O1tGnui?=
 =?us-ascii?Q?eC9x2rZCUmll8Msz9ZN2zhYExOKSaKStEdllFWTGFl5xCNJQ/RYM9rWDKPRu?=
 =?us-ascii?Q?oyCqBqNB90gQcJMpnq1ceiwc+OUmzrUN9Q5RfV7vor61vZMmLWWcHdYZ4e7r?=
 =?us-ascii?Q?IOQRVpsNaMdeQ1jFz+LFLp2bjJeCC4ypHZ2yQkXcg+su+kZqXz/8k+hybMy0?=
 =?us-ascii?Q?b63J5i3i1htyn7rUYyB6rmcYdoxhZPKRmfVvYpkaoLH9sEuqQcmB741z6j4w?=
 =?us-ascii?Q?wUBKfnJfo4J1PLJfZ+DqwNfOKqN3+lsIpQOf5nPUwTpx4OLeA6dmMBkzZNJX?=
 =?us-ascii?Q?djvjMGyMxovCJIYgFGipkKShJ31HbOvavaEGjWovOkd7qELqlYYQsf9JoQDy?=
 =?us-ascii?Q?JYU0XRMjZWq/w29hYYraYVSu6A7c8U1HPs5Qlr7tJbOI88Dg6fd5feD+/SkY?=
 =?us-ascii?Q?Ze/xd3nAzNFvBd/yxVk/pBvcKEIqLRUDKct6Qe9dq4cY91xGbfJfslGFKkqe?=
 =?us-ascii?Q?Bkp47vcaacENpqhqLpk7YdCQ5IvrNfS45dmK9Bje6kvppDQy?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e60808f-6b3e-4683-74fd-08df5f894f5a
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 17:39:05.7360 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EtuJtCDsvyoT0BEwmqjwnTeDlMtJ6CMl9Whu05f2Mf/I0QgUmr8GYKeb+iKdsAbg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB193244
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 06:12:08PM +0000, sashiko-bot@kernel.org wrote:
> > @@ -3648,6 +3671,10 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
> >  	if (end >= i_size_read(file_inode(memfd)))
> >  		return -EINVAL;
> >  
> > +	ret = memfd_pin_writable(memfd);
> > +	if (ret)
> > +		return ret;
> 
> [Severity: High]
> Does unconditionally requiring write access here regress read-only
> IOMMU_IOAS_MAP_FILE mappings?
> 
> iommufd supports read-only file mappings (IOMMU_IOAS_MAP_READABLE without
> IOMMU_IOAS_MAP_WRITEABLE) by clearing pages->writable in
> iopt_map_file_pages() and rejecting writes, yet pin_memfd_pages() still
> pins them through memfd_pin_folios().
> 
> As a result, read-only mappings of read-only, append-only, or write-sealed
> files now fail with -EACCES or -EPERM (lazily on domain attach if the IOAS
> has no domain yet).  This breaks QEMU guests using read-only shared
> file-backed memory with iommufd and would regress stable kernels.

This seems correct, but I don't know if these QEMU guests are real or
not.. A read only DMA mapping in a memfd seems like a fairly peculiar
thing for a VMM to do..

Is it hard to fix?

Jason
