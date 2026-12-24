Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACDF606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xW7TuV1M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9498E10EDFE;
	Fri, 25 Dec 2026 09:33:23 +0000 (UTC)
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com
 [74.125.224.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4290C10E0F2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 04:07:55 +0000 (UTC)
Received: by mail-yx1-f48.google.com with SMTP id
 956f58d0204a3-68215b119ddso1825536d50.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 20:07:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798085274; cv=none;
 d=google.com; s=arc-20260327;
 b=QJ9l1q/EoRBI5alla/K3muONoX4wSORVGh6dCJ2EVVZgr0iUUe7xTDN7YOeHjN75Uc
 ZB/caigXefMLgfnai4DOr8drnN1Zt2gIHnkAIkJLjqZ93JhdCDXuiNS++9U0JSBQk2Kj
 j2EkLJSEuaD6nYdqCZoIQvNRpmOJZkOwFnzEu24HlLkEpGlN5WHRzi1LEDOgC6Sxo/+V
 CWpz5OBI+T3znN2kLlf5PKY/FTyVQhYwiqSev6kd1zxtRlQ+c/7F1GmrhCGWeHSUCLRR
 CLzCgUCrwxUSXM8Mqngo4hjkFIdy5IW0zQXNOkhP0YP+AqdiGR2mz+9iZ46PoeyHHjq1
 9wRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:references:in-reply-to
 :dkim-signature;
 bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
 fh=JuAroTZo8nVUlZlTCQtxdXtbjdybsKnC4+9FVVrdQ5o=;
 b=RKBG1I9SrBS2nJ1oU/HtRElyOfMGanbs8poyAwnI09BZxwn2TNpSdCdryqprv301MQ
 rHbWCJeKBWcRX1WyKXlbn5rNpaaYkTeWDichjBONnw+a3GSwNXgkKKhi7qEvDCobzoXg
 1Pf+MuFyxcaG/kFPgW/HLisTXgnfwhq+zXFCvPDWPJ+hL4FfeNg4hmR8J/enXgwerS18
 3srKpsyNBM9bNx+gN8wqGuDDlhnwhzXlsjDYxm/foqdmXLboMFoxbIBxt/+QPYzyuAoD
 NkHbQyq8eZ6draua7m2/dQ0fh/6h50RMkJlgFwXTgwUbLmmeMAb1TLzBu+DpndvERkup
 bayQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798085274; x=1798690074; darn=lists.freedesktop.org;
 h=content-type:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
 b=xW7TuV1M/9cxsknR/B6tzslYyf4RduJ+8fAq+ponLYUYxDptvultJhrMruTqrmKhJ7
 QYdrvnheDRVSj4dybmHZEzMbiSKcQId4DWTlQ4ScAAIBJKcfvRBW9qKEgGZdttE667ks
 ls8giuLBYehUYdtNkT4y68Gv/xsdbrjt/Rj8wicBpmQO4d/FzwlQPcuzIp3a1NoPOXAh
 Ro8BrgxGoL+AE2Lrgw9MFpTLvibvTvGX4x8JmdtiGshhMblhJigXMTLL6wesscBFfdyS
 bOD1WgCyZaA1VQm4+vNDqbvTnvodTlMWUPBsVTl42WrpjAkB2b7ZqASxwO86ZHEdfwaf
 lA3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798085274; x=1798690074;
 h=content-type:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
 b=0OhJdiqt4CXFUZtEkW48aAxiN3W/BY7MCqRhcKEUodJr9j+F3Jyuz0sjp8aIVbmlzv
 oFLlxcD8mTI+QZADA/Hkj4/2pfwuronNDs84gPQekGbE2P7gcYa2YZeEXpnDlOP7y1z3
 YxOF5ZmO5neKlCZerjnv+rB1uDn68PJdpilaK1IOViwbgRl0yeYxZlqD8lzhcK/JI9yw
 idEINJRpKvhcratksAGsU3qJtZzgAPUFGQFw/2ApHQuelPfZO/BqsjzR9JLd+UE1fJtA
 rOjzLS4SR3wEBPyXMF8OCt1Fde0opOXLmASSgE+PYSL3Gv9ivj/h0LQXIXx+RnpxXS+J
 Cslw==
X-Forwarded-Encrypted: i=1;
 AL+hErGYdWZl8UAMcPfI/aEZLInOCWTOscbaGojF9pKpGt1I0TPk/QHOo+YUfKV+lhIO4nU7AI0yeUoMyms=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGaD5on09bZ7cC7kgCCiyeP8ywIiDFIUXr3chfl7DWJgiND45iG
 QfDioWd2TpQHkSsG4mXpxSegvuCtsdlt1vO82WnK+NsSYz12tyDjpMG2hAeb4tswPG6WJklbCXe
 FCDga644PJcZaIS8jeXDFB+fuP4LA/aQ=
X-Gm-Gg: AZFdTZc65rzVGG1n40T9L/ctlljxJUixkbfwNjwub4pVR2Pd6eeCFBof5sOzIbpf0rb
 8cJMsG4YMOoprD25f2J77yuMLEqa2hyjUIwejtIbmRhJJIWWa0FUMMyvY8DQiazA42GV4MOmvaB
 2bZrv2ps97t/pDN56L0a9UXii5dGRUJ1Tz6jiS98CDx7gNaZUkeJlleoJsc7KBUPzO88t1UosPN
 q7L+OXXrLjRiePBLq3XZoI5GcwtebXw2Iqx0PSIrc/LOFdoeHD/WPmOH2rMt3UZQZrgVwwmTJu1
 o9N33aoVQXvgy8BzA7y6+X+3pO5bTtVfKsUKjcIl3nH03LI4c9CcFlXA22gsf3Xm0X3u0zn3SQ3
 cDnBiNty1HKjicdBlYkxIwYXPHf1qh35s1rqx8wRV5NsTO4/xws2YnUOpCVKdiD9YMA6n+N2LDE
 5JMhbD6qAtbp7VIsnG5Hgm584Ch6KeEWlpJVxdQZEi8OwAS/hzO1L4wp4wYV7uvZ8Y1YajzRmA2
 o/1apTFuJn1qu2vNgy4Qq5P6vSADeMhtNwEeQkiezk=
X-Received: by 2002:a05:690e:4106:b0:682:15c7:8e4a with SMTP id
 956f58d0204a3-68215c79296mr2105883d50.100.1798085274049; Wed, 23 Dec 2026
 20:07:54 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 20:07:53 -0800
In-Reply-To: <CH3PR11MB71771EDDD15A6F98C3992875F826A@CH3PR11MB7177.namprd11.prod.outlook.com>
References: <20261218062521.515-1-luob87709@gmail.com>
 <CH3PR11MB71771EDDD15A6F98C3992875F826A@CH3PR11MB7177.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 23 Dec 2026 20:07:53 -0800
X-Gm-Features: Aa3M54qg9rX5giehAas-pcM-tYF1Yq_CBpKf6aPhXFdShxS97xSqkYwJKXff-II
Message-ID: <CALa7h7F=PGcmfoPiKt7Ws7ER7Si5MU2rXxbkPL8cb35UizCUNg@mail.gmail.com>
Subject: RE: [PATCH v3] dma-buf/udmabuf: serialize sg_table init and map
 bidirectionally
To: "Kasireddy, Vivek" <vivek.kasireddy@intel.com>,
 "luob87709@gmail.com" <luob87709@gmail.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, 
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vivek,

On Thu, Dec 24, 2026 at 12:48:34AM +0000, Kasireddy, Vivek wrote:
> >  	if (!ubuf->sg) {
> > -		ubuf->sg = get_sg_table(dev, buf, direction);
> > -		if (IS_ERR(ubuf->sg)) {
> > -			int ret;
> > -
> > -			ret = PTR_ERR(ubuf->sg);
> > -			ubuf->sg = NULL;
> > -			return ret;
> > -		} else {
> > -			ubuf->sg_dir = direction;
> > +		struct sg_table *sg = get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
> You are ignoring the direction and unconditionally mapping it DMA_BIDIRECTIONAL here.
> It is not clear to me if this is problematic given the mismatch between the direction in
> dma_map_sgtable() and dma_sync_sgtable_for_cpu() below. Can you check how
> other dmabuf exporters handle this situation?

I checked both DMA-API and other dma-buf exporters in the tree:

1. Mapping with DMA_BIDIRECTIONAL and syncing with a specific direction
   (DMA_FROM_DEVICE / DMA_TO_DEVICE / DMA_BIDIRECTIONAL) is valid under
   the DMA-API. In kernel/dma/debug.c:check_sync(), a DMA_BIDIRECTIONAL
   mapping explicitly permits any sync direction (`if (entry->direction
   == DMA_BIDIRECTIONAL) goto out;`), while a unidirectional mapping
   triggers a direction-mismatch warning if a later sync uses a
   different direction. On the execution side, dma_direct, dma-iommu,
   and swiotlb all apply the sync call's `direction` directly, and since
   get_sg_table()/put_sg_table() pass DMA_ATTR_SKIP_CPU_SYNC, mapping
   and unmapping with DMA_BIDIRECTIONAL does not perform extra cache
   maintenance.

2. Other dma-buf exporters that maintain a single cached exporter-side
   sg_table follow the same pattern:
   - drivers/gpu/drm/drm_gem_shmem_helper.c (drm_gem_shmem_get_pages_sgt_locked)
     maps shmem->sgt with DMA_BIDIRECTIONAL, and
     drivers/gpu/drm/panfrost/panfrost_gem.c
     (panfrost_gem_prime_{begin,end}_cpu_access) syncs that sg_table
     with the caller's `dir`.
   - drivers/gpu/drm/panthor/panthor_gem.c does the same:
     panthor_gem_dev_map_get_sgt_locked() maps bo->dmap.sgt with
     DMA_BIDIRECTIONAL, and panthor_gem_prime_{begin,end}_cpu_access()
     syncs it with the caller's `dir`.
   (By contrast, dma-buf heaps like system_heap and cma_heap don't keep
   a cached exporter sg_table; they only sync each importer's already
   mapped attachment.)

Because udmabuf caches a single buffer-wide ubuf->sg on
ubuf->device->this_device across arbitrary read/write DMA_BUF_IOCTL_SYNC
calls, mapping it with DMA_BIDIRECTIONAL avoids direction mismatches
when callers alternate between DMA_FROM_DEVICE, DMA_TO_DEVICE, and
DMA_BIDIRECTIONAL.

Thanks,
Bin
