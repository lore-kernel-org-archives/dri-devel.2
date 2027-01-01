Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C1C606A684
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ravnborg.org header.i=@ravnborg.org header.a=rsa-sha256 header.s=rsa2 header.b=AT15r/Kz;
	dkim=pass header.d=ravnborg.org header.i=@ravnborg.org header.a=ed25519-sha256 header.s=ed2 header.b=2WPlu70b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13A7D10E045;
	Fri,  1 Jan 2027 16:16:12 +0000 (UTC)
Received: from mailrelay-egress18.pub.mailoutpod3-cph3.one.com
 (mailrelay-egress18.pub.mailoutpod3-cph3.one.com [46.30.212.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3734D10E045
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 16:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798820162;
 x=1799424962; d=ravnborg.org; s=rsa2;
 h=in-reply-to:content-type:mime-version:references:message-id:subject:cc:to:
 from:date:from;
 bh=x5A6qIMJCk4A+ELHUYQQv0Zp8QigpEUoX+f7Y9gn2ic=;
 b=AT15r/KzpTMScXmccysVN0hduNGEALgvMimqiXM0VBpJiPLdWNNrLzyRxrcL4ipVm/WDaO25g84+j
 dq0Boc8ioTDoJ2p1CgSa+hwC/Jpk/PZP/HNDfdXaIywNWmoj0VLx6vLTW3ym9xM2CGJ8M2FdZKr8Y5
 RMpW9c/DL7oy+VEcoklr1kBQ+zMnOJMDDBW/xlJK7eTbDXGUSAgKFFzQsz5550obXDTGDD7sppvQH7
 JZWysjr1tDBg5DxHaPrKuNDrloBXkKGf2scVsKqobTrGbdQDB1idFZoy+Un+Jdw6DHq8GCPrLCvu2u
 B973V9N4UtwDu4StPxVfJkzQOqTOLlA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798820162;
 x=1799424962; d=ravnborg.org; s=ed2;
 h=in-reply-to:content-type:mime-version:references:message-id:subject:cc:to:
 from:date:from;
 bh=x5A6qIMJCk4A+ELHUYQQv0Zp8QigpEUoX+f7Y9gn2ic=;
 b=2WPlu70bkRprig0uQddYmDkeh+CVCRJsJ3u7KakdrK17BK2h5G6PejzLDWUvV4UZMGNQI1+ifwGYy
 sFV6IQqCQ==
X-HalOne-ID: a22780f8-05fe-11f2-a456-ef77cf593507
Received: from ravnborg.org (unknown [2a00:fd01:81e9:6100:1db9:99a:b12f:1a57])
 by mailrelay2.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
 id a22780f8-05fe-11f2-a456-ef77cf593507;
 Fri, 01 Jan 2027 16:16:02 +0000 (UTC)
Date: Fri, 1 Jan 2027 17:16:01 +0100
From: Sam Ravnborg <sam@ravnborg.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/etnaviv: flush the texture TLB on MMUv1
Message-ID: <20270101161601.GA527605@ravnborg.org>
References: <20270101134641.GA383686@ravnborg.org>
 <sashiko-outbox-294762@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-294762@kernel.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sashiko
 
> [Severity: High]
> Is it safe to write VIVS_MC_MMU_TX_PAGE_TABLE via MMIO in
> etnaviv_buffer_queue() while earlier jobs are still executing on the GPU?

Tested this with a patch that wrote 100 times to the register, and
counted how often the texture was busy.
Did this with a full dEQP run.

Everything looked good.

My LLM said:
                                     GC2000 r5108   GC880 r5106
  wrong textures without the patch   53 of 6391     12 of 8406
  wrong textures with the patch       0 of 12926     0 of 16395
  wrong textures, 100 writes per job  0 of 6386      0 of 8788
  writes with a busy texture unit     56901          115680

No GPU hangs and no MMU faults. 3259 dEQP tests with 100 writes per job
gave the same result as without the extra writes.


> Triggering an asynchronous TX TLB invalidation over MMIO while an earlier
> job's texture unit is active risks translation faults or hangs on untested
> MMUv1 revisions (etnaviv_gpu_enable_mlcg() disables TX clock gating on
> GC2000 r5108, while most other MMUv1 GPUs leave it enabled).

GC880 does not disable TX clock gating, at here is was OK.
I also tested on a GC860 r4621, and no new hangs here.
I have no other MMUv1 available to test with, this is the data point I
can give.


> Even when the hardware tolerates the mid-flight write, flushing at CPU
> enqueue time causes mid-render TX TLB misses on the running job and allows
> it to refill stale TX TLB entries before job N begins.

This is what my LLM said:
I do not think this can happen. The mappings for job N are in the page
table before the job is queued, and writel() makes sure they are visible
before the register is written. So what is loaded after the write is
up to date. Mappings used by a running job are not changed.


> Previously, VIVS_MC_MMU_*_PAGE_TABLE registers were written only in
> etnaviv_iommuv1_restore() while the front-end was stopped, and
> etnaviv_iommuv1_context_alloc() notes that MMUv1 page-table updates require
> a stop-the-world operation.
The comment:
        /*
         * MMUv1 does not support switching between different contexts without
         * a stop the world operation, so we only support a single shared
         * context with this version.
         */

In our case we are not switching context, the pagetable is the same.
Also, all experiments with flushing in other ways did not help.

Your comment triggered several extra rounds of testing and everything
looked good. So I am more confident in the patch now.

	Sam
