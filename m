Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998AC606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4W6qjfF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60F6E10F49A;
	Tue, 29 Dec 2026 10:20:17 +0000 (UTC)
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com
 [209.85.222.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EC7A10F095
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:32:32 +0000 (UTC)
Received: by mail-ua1-f46.google.com with SMTP id
 a1e0cc1a2514c-9a3703e7e96so2906537241.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 23:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798529551; cv=none;
 d=google.com; s=arc-20260327;
 b=S6iWwWiTMyJ0Byl4A8AT/Je+0wlfGnRBIbrv2xcGJ7VKaOw2gvCUEivGKkmkKGPKs5
 aK0e2oEOQnAc5U/eXq/loCj46rlw3/2yAVr7GJAIu/Sc3rNYTmKrQoBkkhB8AY+ppb87
 BGwUS6TTZ2AHoeTvGhH+1PMDgjqyngW0sBs+FFQCiBQ/ywJ8cECS+k1oUm118eqbyNrw
 dPl9fkpLWFBTMOFARraPv5QrPuu8l2v/ls5eDLBLAJEyJ0atCzxqsvYSKHjVlvB9V/bf
 /D6MawYyHQcatgQbGJrG3t6Qe20dhJEdj9+TbPd8oucP3joSzP3GJd49RvN515bdRM/4
 /cRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:references:in-reply-to
 :mime-version:dkim-signature;
 bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
 fh=1LZXhIjInFq14IbsIoq+SOaI62JstIc+QeJY9IJADoc=;
 b=ItWkqhB3JNbGL2oLVaNS559A0b9eYm1btDnYx44kxakCA7pMWnkBi97gtQL+kQ6erJ
 giwxfD+pSoJt1t8dM3HR4bVv2bXE6by5aj3JH56Dx1OMUbCFrjpNUoSH0S1KbaH7QaGo
 MoEt1LCqM+IbumVj76biL3Ivt4tu18XB41whfyR3GIBP6QJHa7t3p98ZezLVzJvXgoi6
 RCehHKJmV53/ZGU9WpIz4PnK9aLNNPSD+wpYsUqqWSWzI3dW4nnxGCeBYXhoh1AHf32W
 RSaUfF7gxo+6oQrYzsGvsVRPpYd8p5xHcLZ4ZrBdP6p/mLeafbnGkQZGBRTwCYwD0dZm
 P0LQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798529551; x=1799134351; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:references
 :in-reply-to:mime-version:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
 b=S4W6qjfFVF5VfCXcpP240uMjeB2kKRSiGue9w4UaUIsztbH3lL2B2I81A2KyFh9v8c
 ZxCu1fhw27EEoFQ2QUYLw4sua7jcJq5B8F6UgdCcAh6cvO5Mfnm7UCbM9Uqp+1blzQO+
 IeD9a34SxSqRjJL/8+boqQhiCQP+6dSrz+FICH6GUOHdFQDQT4H4ucF+U3wdnTNsKS1J
 3Fo41Dg49rNVEx9XsFrCSvaEFrbPNVcv4gbgtHj967y1XqVR/qm/GS7eFP73goPsXMwi
 f5GqFeyQWBNDDQYkliFpTquADb1umJLwRYZHH95WkhqY7gQ7O2N5RBitbWbEpywaYkF8
 QTcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798529551; x=1799134351;
 h=content-type:cc:to:subject:message-id:date:from:references
 :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
 b=XpaWcjQspbVQVb8co0EtYYFC9TMCfQHnxnDrsA9ofB4cjNBezCxbfE1efGE5S+spK1
 HVShfj9ycwJ7y+mNZmt9121rWRw4sf/l9hNRRYCQqm9FPKUCLRBaOgoCplWo4eaDtoZm
 VKFpl71SR36TR0p3rxF9aayAAY7kivyjeN1tT7Ha4EWXPEqmuV/AyGYea+iPi9zR0pyj
 xXmix0MjiCJBAZTh8CPM9WU0yscRkLDC0S4TCQziyIgIabMoNrpvDYFOjOlcS+jR6FnH
 6oAxO6ry0kHT2ehdIQTCKuDCO0dKGffhcx0YIVXAgUJmB4d1kTHDcera+eNNCiIsfpxk
 VlYw==
X-Forwarded-Encrypted: i=1;
 AL+hErHcS0dkr4WiIHNv3al4nmaD3K16oYHYf2lWQIt5kH/YIZpAbEVS7vCVRuZ8xOvRUMNV12xeIGF1GPo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHH07LCIjoUM8m6yUvqjMwNKKMkhgjK0S81vKO8Rg4tKmUTmwZU
 RX8rq2bDvb8Rf9kBvct6sjyM0ScTDEb0bMeyiI/B5CpqgYPyF2TqcRs6WU2peq4yvlzUfKYb9G8
 UjX5iFmOwWOhLh9+jTqfngXe2jT5oWsg=
X-Gm-Gg: AZFdTZeQQ/I48//llUJGwidUg/kQDxeX7f6u3mV82ZUPYhniVkp7FXFRSTDtDkSREK/
 PjzGiR523DkzKu39KduKaV5HJB50sVA6MjQufsWw4eK8kS6+cY4Pun3Y6inSOUBgy5NQZjoHf47
 oMfMVPzQLDUtc2tgu41wVft0QG6YX4Q28FXuQUDPAKyFZ7j+WZxHquL69JXO2d8Fe2Z/QEaA/oK
 9Ivme9bC7R1eZbA+D0sekiJ8xoXFukk3ur7FNzwSB85r6CiMKv1aG5v5cT217GEXYFXQxVUwU16
 ulgQGxAhtokhfYQSbgAuYQOp9ppHE+5xcE1womwld1FDKwj5Wt8/sWOJ1V7+EK6hbtp+3Mwq5D0
 1za7rlOpHo/G/U6nhLKeYykcYdikYcwHEXrq9Mf0yWZiBmq2VZDfQg4oS5ELyBLyRLxfwBTiO9y
 EqoBROdiHF1BKnP1aEqB1MQ6AH+iy/w7w90YDROTqBAUNqIWKc1kg1Cbb7RgE/XqZTsrPE/mFN8
 Dz4h5yjOHdIkVquGPmU17AFrw==
X-Received: by 2002:a05:6102:449b:b0:7db:867a:ef76 with SMTP id
 ada2fe7eead31-7ddc00a5dd0mr7414584137.24.1798529551389; Mon, 28 Dec 2026
 23:32:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Tue, 29 Dec 2026 07:32:30 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Tue, 29 Dec 2026 02:32:21 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST; 
 Mon, 28 Dec 2026 23:32:13 -0800
In-Reply-To: <DNRBZCQDDPDP.8TZW3D0LM7IP@nvidia.com>
References: <20261218-perf-nova-pt-prepare-v1-1-9802a38b1cc1@gmail.com>
 <DNRBZCQDDPDP.8TZW3D0LM7IP@nvidia.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 07:32:30 +0000
X-Gm-Features: Aa3M54pifI5FHLxsJR-faGIOsO7yzX6qalcg011_B3Zo-hYOD3NIR4NMOtVkuLU
Message-ID: <CAKHwh-E4HXPhHY_DqcXOYgfNn4b06G1E6tTbDXyqHW6rAwm4tA@mail.gmail.com>
Subject: Re: [PATCH] gpu: nova-core: mm: prepare one path per leaf page table
To: Alexandre Courbot <acourbot@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Gary Guo <gary@garyguo.net>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, Alexandre. I tried your suggestion in a local v2.

MmuConfig::leaf_tables() yields a LeafTable and the range of PTE
indices covered in that table. The preparation helper takes a
LeafTable, so passing a Vfn is now a type error.

install_mappings() and invalidate_ptes() use the same iterator.
They walk the directories once per leaf and write the covered PTEs
without reading them first.

I checked both MMU layouts with a mock walker, including ranges
that cross a leaf boundary.

Eliot, should I post v2 against drm-rust-next, or is there an MM
branch or series I should rebase onto first?

Thanks,
Peder
