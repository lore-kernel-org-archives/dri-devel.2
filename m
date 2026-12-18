Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B375606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CUoyM+Ri
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 848B910E42C;
	Fri, 18 Dec 2026 05:52:17 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C14A510E71F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797573130;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=aY7qOmxt1qVzdiQ7d58xUvsSfjnAxAdtfKXRxacfoFQ=;
 b=CUoyM+RilqpP/z9J2tjoekjOWI7HJHbjciz2pZ0E6D962LMJk0ygmrCUnHzYRithTeYng8
 c+KhsrSlKuwwKr67IT+28GVXOTFejCeRhZatp3GyLyL5LybXP8BzCcKwSToqbpxzn5A56+
 6MRnSOSINhBQRdxZ6g8yD5bHXSzSm4k=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-495-UhnGsg16MnaNz4znmJkcNA-1; Fri, 18 Dec 2026 05:52:08 +0000
X-MC-Unique: UhnGsg16MnaNz4znmJkcNA-1
X-Mimecast-MFC-AGG-ID: UhnGsg16MnaNz4znmJkcNA_1797573127
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-5c3a0b8a7a3so666846e87.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:52:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797573126; x=1798177926;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aY7qOmxt1qVzdiQ7d58xUvsSfjnAxAdtfKXRxacfoFQ=;
 b=08U8uoe0VqJpq0lcadOim5E2EMPiJS+w7K79RE1PppZE8Uvz6dSkt9FO5rjMlD2rkQ
 k/tffco7AFkjZ7dQjNHq/VdaYWuBrhXHQcKF1eKhourX/SqQ1UyFgsESRqn7L+dhjjf4
 LHtrU+aqxPpnHFPyPugoZsa5HqHj4dIst1A7J/xrcKqNFFnkF1saseidauS8Csiam41q
 mUfb7wiodqW2hdu2nxDITsGFDPLfemnBrM5VtEVylIhn5xFSsaJtIr+Td2AgwRUTkV+B
 oznmLVUzfO4hgRm+zX1LIt41vaFEwm4eIXgum79a9GbBh9g95P1SLcfNPb4320sL9Tfh
 s1hw==
X-Gm-Message-State: AB4q+uHcrICZy0b/Kpdc/ClSATpyg0HtUZFbLSM1Cho394Lylmh9wZxb
 eLIWavo1PF2CgSgo8mut1WJ+SPsCWLcSmagdT3lPuooMyWyMNJ2XlPLL9S+USY3W4mI86fBr/FQ
 32g4dRAYLVyDqhz4Lw0PMHB2d1uA0klftGgFYu2yoP46/RXJ8jQ3hCiR/vR1MY+u1bSOX
X-Gm-Gg: AZFdTZcFa9d2FkKGanKQtRDBf36Brg1J5qwsiOcnB7k7wVRhkZQmAd7mnuFE1XJJ6cA
 vYbbxoJZaGnDvu0bhZF8DPAqEiIy9gelMZ6bUDK1EiW7472ohoxhHsIWr64il58tA7g/iM0WhJa
 MmRNBLEycbHUfUmwG+J+zSbkeEkrCrla9VyUGInvmp9Eh+ZYN+kf8yVLuUhitk5XcK7ZWkmu+XL
 XzywazoNxa9bTGK69tC7ktsMdPe8mnab4jog7x/Cl2KBqtjlZsMrRxOmTu2tl/yYRss0//AExr9
 bYKmOFuJKnFac+kA1qMeJ5/4dcSF6WCjIK2DxdC2z2xatjuRSd2vnepGRMCN2M3BxBkZ3CaBT92
 YpyqmCRIF2TA3XIXYsxv1oW6/eJe7x9dV3LWk/i7yEhFL4RQ3V6YvEN7tF/I5tt7RCBNTud8FKD
 dTx0Hnn9KykpwXtGw=
X-Received: by 2002:ac2:4f12:0:b0:5c5:4c0c:3e4b with SMTP id
 2adb3069b0e04-5c55aec2447mr1148416e87.53.1797573126384; 
 Thu, 17 Dec 2026 21:52:06 -0800 (PST)
X-Received: by 2002:ac2:4f12:0:b0:5c5:4c0c:3e4b with SMTP id
 2adb3069b0e04-5c55aec2447mr1148406e87.53.1797573125958; 
 Thu, 17 Dec 2026 21:52:05 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de3a15e7sm17486601fa.14.2026.12.17.21.52.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 21:52:05 -0800 (PST)
Message-ID: <9e62b07d-2816-4aef-a56f-c14a2839e7fa@redhat.com>
Date: Fri, 18 Dec 2026 07:52:04 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 19/19] drm/nouveau/svm: add support for migrate on
 fault
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-20-mpenttil@redhat.com>
 <sashiko-outbox-276731@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276731@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 84l3hW5FuAbCAv6zKEJp6n6sWSy3QLC33tAOPbX60g8_1797573127
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 06:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/nouveau/dmem: aborted fault migration hangs teardown and
>   frees chunk BO
> --
> 
> commit 3e588e5bd892baebe9cb8daef626fee46a787809
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> drm/nouveau/svm: add support for migrate on fault
> 
> This commit adds opt-in lazy migration on GPU page faults for Nouveau
> SVM, gated by the svm_migrate_on_fault module parameter.  It uses
> HMM_PFN_REQ_MIGRATE in nouveau_dmem_migrate_fault() to fault and migrate
> system memory pages to VRAM in a single walk.
> 
>> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> index 2b92f9f896634..9f5c7f0ff06c9 100644
>> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
> 
> [ ... ]
> 
>> @@ -973,11 +1145,367 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
> 
> [ ... ]
> 
>> +int
>> +nouveau_dmem_migrate_fault(struct nouveau_drm *drm, struct nouveau_svmm *svmm,
> 
> [ ... ]
> 
>> +		/*
>> +		 * Commit the migration only once the copy is confirmed. On abort
>> +		 * the DMA mappings stay, and here they map the sources: keep a
>> +		 * reference on each copied source folio, so a source restored by
>> +		 * finalize can't be freed while the engine may still read it.
>> +		 * The destination VRAM folios stay referenced as well, as the
>> +		 * engine may still write them: their chunk can't be torn down
>> +		 * then, so unbinding the device warns and waits. Migrate on fault
>> +		 * is turned off after this.
>> +		 */
>> +		if (fret) {
>> +			for (i = 0; i < npages; i++) {
>> +				struct page *spage = migrate_pfn_to_page(migrate.src[i]);
>> +
>> +				if (migrate.dst[i] && spage)
>> +					folio_get(page_folio(spage));
>> +			}
>> +			nouveau_dmem_migrate_abort(drm, &migrate);
>> +		}
>> +		migrate_vma_pages(&migrate);
> 
> [Severity: Medium]
> Can aborting a fault migration here free chunk->bo while the copy engine
> may still write to it, and permanently hang driver teardown?

Yes, the comment understates it. This can only happen after a fault
copy that was never confirmed, i.e. a stuck copy engine, which has
never been hit in testing; migrate on fault turns itself off after
that, and it is off by default.


> 
> When a fault migration copy cannot be confirmed (for example, a fence
> timeout), nouveau_dmem_migrate_abort() unlocks the destination VRAM folio
> and zeroes migrate.dst[i] without dropping its allocation reference.
> Because the folio is never mapped into a process page table,
> chunk->callocated and chunk->pagemap.ref stay permanently elevated.
> 
> On driver teardown or PCI unbind, nouveau_dmem_fini() calls
> nouveau_dmem_evict_chunk(), which cannot evict the unmapped folio
> (migrate_device_range() -> folio_migrate_mapping() fails with -EAGAIN due
> to the leaked reference).  nouveau_dmem_fini() then unconditionally calls
> nouveau_bo_unpin_del(&chunk->bo), releasing the backing VRAM BO despite
> the leaked destination folio, fires WARN_ON(chunk->callocated), and
> blocks forever in memunmap_pages(&chunk->pagemap) ->
> wait_for_completion(&pgmap->done).
> 
> The comment above notes that unbinding warns and waits, but
> memunmap_pages() never completes once the device-private reference is
> leaked, and chunk->bo is still unpinned and freed beforehand.
> 

