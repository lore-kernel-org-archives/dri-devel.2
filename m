Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10390606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=UxSP3CF0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66FF9112F69;
	Thu, 10 Dec 2026 22:05:48 +0000 (UTC)
Received: from mailout-l3b-97.contactoffice.com
 (mailout-l3b-97.contactoffice.com [212.3.242.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C244810E187
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 22:05:02 +0000 (UTC)
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
 by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 1751E6D29;
 Thu, 10 Dec 2026 23:05:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796940298; 
 s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com; 
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
 bh=UPdFo4Uh+ebDGIUdagYeDinSRHFcFU9rK0d5UDSCSWw=;
 b=UxSP3CF0We7NifmFCGZlKRp4nfjG2/lwMrq8MiXCfudJJLCoeYY86x6XdZ31vLbr
 bfzgS4dPZ2B8rby+9Z4SavDAvFbo/rlEBi0vXMi4HO/1u3Z2EI4AkV775EapGDivyvu
 U3im02R3pjoLi6JpILztHMJV9hvzH7NdHqzB8Bf2UUT4vJH7wxDU4oCcYcH+YAnUCe+
 YYK9IQ5OqrTNG03bfNLAwnXN/ymoLa/J7HD4cZAukx3+RGbdhv8rXp5ZobsB8E2g3Zb
 TqHL9vzhvBks21APBL+Dwp9dfyN0TZOi2OfjucB28hg8TBmjtXvHHSZLFaYae9ySntJ
 fPYy7U4rMg==
Received: by smtp.mailfence.com with ESMTPSA ;
 Thu, 10 Dec 2026 23:04:56 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Maarten Lankhorst <dev@lankhorst.se>
Cc: Maxime Ripard <mripard@kernel.org>, Natalie Vock <nat@pixelcluster.dev>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 cgroups@vger.kernel.org
Subject: Re: [RFC] cgroup/dmem: which cgroup should a buffer moved back by
 another task be charged to?
Date: Thu, 10 Dec 2026 23:04:58 +0100 (CET)
Message-ID: <20261210220434.10197-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <3a3d3125-cbab-4010-9dd9-766138c0e14e@lankhorst.se>
References: <20261209034500.665907-1-brianwitte@mailfence.com>
 <e7e61306-f83a-40d2-9e5b-fbb66d8c6748@lankhorst.se>
 <20261209212725.81184-1-brianwitte@mailfence.com>
 <3a3d3125-cbab-4010-9dd9-766138c0e14e@lankhorst.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: ml7BAvpi319T5a21kfzHSTYStUKDmWXI4+wyB3uaSL4=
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maarten,

On 12/10/26 11:38, Maarten Lankhorst wrote:
> Scanout in VRAM is usually a hard requirement on discrete.

Understood, no GTT fallback then.

> I'm not sure whether a separate switch is required [...] it could be
> having a default behavior or an explicit max is enough.

Agreed on the split; an explicit max is enough: implicit pins counted,
not limited, until someone sets one. With creator charging the pin
counts against the pool that holds the charge (bo->resource->css), so
a client buffer pinned by the compositor counts against the client,
as in your 2025 xe patch [1].

The scanout failure I reported isn't about pin counting. amdgpu's
first scanout moves the buffer within VRAM to make it contiguous,
and the new copy is charged before the old one is freed. Client at
its limit, compositor in another cgroup, R9700, series at
97101f08fa87, n = 10 each:

  client's dmem.max               pin
  current                         -ENOMEM
  current + buffer size           OK
  current, scanned out before     OK, no move
  current, buffer evicted first   -ENOMEM

Proposal: a display pin may take the second copy past dmem.max until
the copy completes (~3 ms here), and an evicted buffer may come back
past the creator's max by its size, shown in dmem.current. Everything
else stays at the limit until max_pin exists.

If that matches what you had in mind, I'll post the series with this
as a ttm_operation_ctx flag. Or should it wait for charge_pin()?
If you respin the 2025 pin series, I can run it on amdgpu with the
same scanout test.

[1] https://lore.kernel.org/all/20250819114932.597600-8-dev@lankhorst.se/

Brian
