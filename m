Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6B0606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmDTQzNR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 586871124AE;
	Thu,  3 Dec 2026 10:16:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 037BD1124AE
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:16:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD7DA4148A;
 Thu,  3 Dec 2026 10:16:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66BCA1F00899;
 Thu,  3 Dec 2026 10:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796292966;
 bh=jv6czP0Aj1q3f968acMSQG2oya7xCN/Zgu4f4CgkDHo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cmDTQzNROjReoxYWuuK8WCMlS93QvTkKksJaiexlDr7IHnLft8fiwroPMFcV+32R5
 jexUbGWk3apUi6mAlQ4OwSZJLvHmji4n3OpaeSIaKY72VIiY0jZRahfRw884hyZc0x
 rKaEB6cd01T4PkbvCfvEz2oiiHM/2Ci1hXWhVExNcwECUvBi5hAbOQjsKOn4r99N0N
 +87ThCjFFOwYHik1+1k+TgFlIpSuYkZ1GmdqVHQDbbxzjkhh+G8CC5bCqPNNm68Rnc
 3xIqoyx9V8NgJCpDDvXKZMFo51Vl1tXV6+ZWFiyAI3R9QlP82j1276eUKLT6yyLkN8
 3JVpjD2z2C2tg==
Message-ID: <sashiko-outbox-247546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 14/23] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, 
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>,
 "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>,
 "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Heiko Carstens" <hca@linux.ibm.com>,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>,
 "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>,
 x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261202095446.2029567-15-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-15-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:16:05 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] irqchip/gic-v3-its: sleepable alloc_cc_shared_node() called in
  atomic context
--

commit 7bc078950f204b97107cefaed10cb60658f98e21
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

irqchip/gic-v3-its: Allocate shared tables using CoCo shared memory allocat=
or

This commit converts GICv3 ITS table and command queue allocations from
alloc_pages_node() and set_memory_decrypted() to alloc_cc_shared_node() and
free_cc_shared().

> diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v=
3-its.c
> index ada5c30af41ea..cc64384109def 100644
> --- a/drivers/irqchip/irq-gic-v3-its.c
> +++ b/drivers/irqchip/irq-gic-v3-its.c

[ ... ]

> @@ -213,47 +212,18 @@ static DEFINE_IDA(its_vpeid_ida);
> =20
>  static gfp_t gfp_flags_quirk;
> =20
> -static struct page *its_alloc_pages_node(int node, gfp_t gfp,
> -					 unsigned int order)
> +static void *its_alloc_node(int node, gfp_t gfp, unsigned int order)
>  {
> -	struct page *page;
> -	int ret =3D 0;
> -
>  	if (node =3D=3D NUMA_NO_NODE)
>  		node =3D numa_mem_id();
> =20
> -	page =3D alloc_pages_node(node, gfp | gfp_flags_quirk, order);
> -
> -	if (!page)
> -		return NULL;
> -
> -	ret =3D set_memory_decrypted((unsigned long)page_address(page),
> -				   1 << order);
> -	/*
> -	 * If set_memory_decrypted() fails then we don't know what state the
> -	 * page is in, so we can't free it. Instead we leak it.
> -	 * set_memory_decrypted() will already have WARNed.
> -	 */
> -	if (ret)
> -		return NULL;
> -
> -	return page;
> -}
> -
> -static struct page *its_alloc_pages(gfp_t gfp, unsigned int order)
> -{
> -	return its_alloc_pages_node(NUMA_NO_NODE, gfp, order);
> +	return alloc_cc_shared_node(node, gfp | gfp_flags_quirk,
> +				    PAGE_SIZE << order);
>  }
> =20
> -static void its_free_pages(void *addr, unsigned int order)
> +static void *its_alloc(gfp_t gfp, unsigned int order)
>  {
> -	/*
> -	 * If the memory cannot be encrypted again then we must leak the pages.
> -	 * set_memory_encrypted() will already have WARNed.
> -	 */
> -	if (set_memory_encrypted((unsigned long)addr, 1 << order))
> -		return;
> -	free_pages((unsigned long)addr, order);
> +	return its_alloc_node(NUMA_NO_NODE, gfp, order);
>  }

[ ... ]

> @@ -3000,12 +2970,12 @@ static int allocate_vpe_l1_table(void)
> =20
>  	pr_debug("np =3D %d, npg =3D %lld, psz =3D %d, epp =3D %d, esz =3D %d\n=
",
>  		 np, npg, psz, epp, esz);
> -	page =3D its_alloc_pages(GFP_ATOMIC | __GFP_ZERO, get_order(np * PAGE_S=
IZE));
> -	if (!page)
> +	table_base =3D its_alloc(GFP_ATOMIC | __GFP_ZERO, get_order(np * PAGE_S=
IZE));
> +	if (!table_base)
>  		return -ENOMEM;

[Severity: High]
Does routing its_alloc(GFP_ATOMIC | __GFP_ZERO, ...) through
alloc_cc_shared_node() call might_sleep() in atomic context?

allocate_vpe_l1_table() is called from the CPUHP_AP_IRQ_GIC_STARTING
hotplug callback (gic_starting_cpu() -> its_cpu_init() ->
its_cpu_init_lpis()) with interrupts and preemption disabled, as noted in
d1bd7e0ba533 ("irqchip/gic-v4.1: Use GFP_ATOMIC flag in
allocate_vpe_l1_table()").  Unlike set_memory_decrypted(), which returned
early without calling might_sleep() when memory encryption was inactive,
alloc_cc_shared_node() unconditionally calls might_sleep() at entry before
checking gfp flags or CC_ATTR_MEM_ENCRYPT.  On GICv4.1 systems with
multiple CommonLPIAff groups where a secondary CPU allocates a new VPE L1
table, this triggers a sleep-in-atomic-context splat even on non-CoCo
systems (and sleeps in atomic context if CC_ATTR_MEM_ENCRYPT is active).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202095446.2029=
567-1-aneesh.kumar@kernel.org?part=3D14
