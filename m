Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E8D606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LrmBxodp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A2D410FE8C;
	Fri, 18 Dec 2026 05:45:10 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51B3A10EA7C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797572703;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
 b=LrmBxodpHIwcEabCiQUGrBSsQL0D7/BQm/rbYQ2NwcGB6XbP6VAhiSyBf66XabkHqeBNn9
 hCH9Cr/hQZbFM4aYuI10fcL6Z5p0lYVuQa0rpcTu88+C6dhRvLrDRTZYA+c1rgixk93diI
 5ZxLAo5Eqi9YUC0UQcNaZiSQ8WDWiqM=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-191-bl_6o_S5PY6E3Ib6sUxEow-1; Fri, 18 Dec 2026 05:45:01 +0000
X-MC-Unique: bl_6o_S5PY6E3Ib6sUxEow-1
X-Mimecast-MFC-AGG-ID: bl_6o_S5PY6E3Ib6sUxEow_1797572699
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-3b4cd126b56so1297271fa.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:45:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797572699; x=1798177499;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
 b=U5x57LmpQoElq8tobmuAxMshFDpgMqkv3YsbRmeujC4KR+HwwpRbTD+5rfhSOiBUaM
 gk4yUFwItLnZw2V64camsoX6isuuPJJs3TuBUtfVsMC5MOW51MWNw6k518Wiu9QSh2Sc
 X8bnCM6xUgrK6wqIDgjSshuBicidIB2lEE9bXXJqh3M/BLbfDn2n2gnVAey2d5KGkkFJ
 JM0bPSz3T/FQK9Iuds+je3n9cYTKXUVif/OnQJn1VVzxXNOEWaFT8395JY0ymRrwRP7s
 YPYhphIfqwTidHy+0IeSX0FzdKAh2Mir/6Zm4lsNekkBm1JzJD0eDrdzu3sAQ2fV3yp4
 76Cg==
X-Gm-Message-State: AB4q+uE5xC6l1wJAAhgRK49cdyHa7i8bR6VPFzwrDROQgb5IcKdYesLO
 HC8gC9gTtbT8NjcojFFkqVmHRW4I8tX9BLobwdF0pQEyiYoNAkuf06CxjyVk+mNWX6WOYOwcDLO
 Yx93VgQwPpRdVJWEZuOMatSc61JEoHLzj6xUeSBwT8RdtoV6AC/dMTjp4GXc8hLgP8nrn
X-Gm-Gg: AZFdTZfzQ2dZVaOKpwpD1ymygbst2D6Vkx8Y9YNCAcBrhokxh3CZ1pgSqnoLfno42J/
 UjVl5jT+sKWyOCpKBlAaJotmrMortT6s8X8mRtUJcR0oBsDuFRvBRlO3zVmArMVex3TZxpP3G3C
 sQAtr2rdq+V92yKn0rk/xITbZMkkKSwCZ9OdQCjLDAU76foZI2B9+0LUkd7w8ADweX+DjU1yhd3
 XCsD3kOm5wvaOYi2WbjlOpcP/FRzfxWQ1VuIKW7DS2uvVpYXaiJBvavvq1dasuClVoYYo3g/lDO
 v7ZtqYt2f73H6+fWw1C0DchpHGxFqDXGr8Kub+JRCITjdJi15tSdGrQZPUo6vN0BMHhc8HWLNvg
 kfs/OiHY/xdlY2+LCDZ4mFVVnklXiB0oCKSZK2dKPOGUHakitl6b/yH/PPJrM6Qh/CCMfeBnvbm
 QS46YyPaVhMwu3rOE=
X-Received: by 2002:a05:6512:3054:b0:5c5:52d4:cee with SMTP id
 2adb3069b0e04-5c5554ffe52mr1081566e87.6.1797572699308; 
 Thu, 17 Dec 2026 21:44:59 -0800 (PST)
X-Received: by 2002:a05:6512:3054:b0:5c5:52d4:cee with SMTP id
 2adb3069b0e04-5c5554ffe52mr1081554e87.6.1797572698777; 
 Thu, 17 Dec 2026 21:44:58 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5403f2a07sm2279580e87.28.2026.12.17.21.44.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 21:44:58 -0800 (PST)
Message-ID: <510f5987-2e30-4b69-8768-0b768e5e3735@redhat.com>
Date: Fri, 18 Dec 2026 07:44:57 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 17/19] drm/nouveau/dmem: commit migrate_to_ram() only
 after the copy is confirmed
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
 <20261217044208.3464597-18-mpenttil@redhat.com>
 <sashiko-outbox-276729@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276729@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: pr_o6Kw9ndAnxWaqqwZY3OtZLeujwThsu_5MeTv5UR0_1797572699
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
> - [Medium] drm/nouveau: unbounded folio and DMA leak in
>   nouveau_dmem_migrate_abort()
> --
> 
> commit 9c1168da5ddeb287b6e798d13b249b09bef4cd2e
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed
> 
> This commit pre-allocates the migration fence, holds the copy channel lock
> across queuing the copy and emitting the fence, and waits for the fence to
> confirm the copy before committing the migration in
> nouveau_dmem_migrate_to_ram().  If the copy cannot be confirmed, it aborts
> the migration so the device-private PTE is restored.
> 
>> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> index ec6332d7d5b3c..218e016475f07 100644
>> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
> 
> [ ... ]
> 
>> +static void nouveau_dmem_migrate_abort(struct nouveau_drm *drm,
>> +				       struct migrate_vma *args)
>> +{
>> +	unsigned long i;
>> +
>> +	for (i = 0; i < args->npages; i++) {
>> +		struct page *dpage = migrate_pfn_to_page(args->dst[i]);
>> +
>> +		if (dpage) {
>> +			folio_unlock(page_folio(dpage));
>> +			args->dst[i] = 0;
>> +		}
>> +	}
>> +	NV_ERROR_ONCE(drm, "svm: copy not confirmed, migration aborted\n");
>> +}
> 
> [ ... ]
> 
>> +	/*
>> +	 * Commit the migration only once the copy is confirmed. Without a
>> +	 * fence the copy can't be confirmed: treat it as failed.
>> +	 */
>> +	fret = nouveau_fence_emit(fence);
>> +	mutex_unlock(&drm->ttm.chan_lock);
>> +	if (fret)
>> +		nouveau_fence_unref(&fence);
>> +	if (!fret)
>> +		fret = nouveau_dmem_fence_confirm(&fence);
>> +	if (fret) {
>> +		/* finalize restores the device private pte, data intact */
>> +		nouveau_dmem_migrate_abort(drm, &args);
>> +		ret = VM_FAULT_SIGBUS;
>> +	} else {
>> +		dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
>> +			       DMA_BIDIRECTIONAL);
>> +	}
> 
> [Severity: Medium]
> Can this leak destination folios and active DMA mappings without bound?

Deliberate and documented (see nouveau_dmem_migrate_abort()): with the
copy unconfirmed, the engine may still write the destination, so it
can't be freed or unmapped safely. It only happens with a stuck copy
engine, which needs a reset anyway, and it has never been hit in testing.


> 
> When nouveau_fence_emit() fails or nouveau_dmem_fence_confirm() times out,
> nouveau_dmem_migrate_abort() clears args->dst[] without freeing the folio
> or recording it for teardown, and dma_unmap_page() is skipped.
> 
> Because neither failure sets dmem->migrate.chan->killed, a process catching
> SIGBUS and re-faulting the restored device-private PTE can repeat this
> indefinitely, leaking up to 2 MiB of host memory and an active DMA mapping
> per fault and leaving dangling mappings on device unbind.
> 
> Could the abort path latch a failure state so later faults bail out before
> allocating new destinations, and track aborted entries for cleanup on
> device teardown?
> 

