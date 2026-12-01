Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55106606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=go7GQHgc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2FBA10F914;
	Tue,  1 Dec 2026 14:00:55 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DB1C10F937
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796133648;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=nOenDx/8kku2bbWi5soFlLFbjz9NDN8XW04EZYszX9I=;
 b=go7GQHgcSu6nXKxu09RZJVw8RqAzDADPAFlIvbtRq/qRZBpA4XmYCGs0WUfvh7Nw1n2n7O
 sAmPmB/uvjGvIJ5YXx82y7YKODTtPTgiTcE5zJUvLqAILStWqiHf5WiPpHEsP2uVQoL0uD
 oEgI/5nLqkFS4w+IoHLMFWErZNEv7aA=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-98-W_bK5DQ-O4SSA8iSq2XpCA-1; Tue, 1 Dec 2026 14:00:43 +0000
X-MC-Unique: W_bK5DQ-O4SSA8iSq2XpCA-1
X-Mimecast-MFC-AGG-ID: W_bK5DQ-O4SSA8iSq2XpCA_1796133642
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4a359c7f47bso98404335e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 06:00:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133642; x=1796738442;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nOenDx/8kku2bbWi5soFlLFbjz9NDN8XW04EZYszX9I=;
 b=YLcqINTkVjm8ajcI7dew6ruX6qwITTUtaLoX7nyDR9sIsElqv4KUYf5XoUEkzms3OB
 nb/AhHxhlWNwmMvvSsLI1X1j0hDaV+nYq1l42vnyRPznq+Nnupkc9nCxgHQPR5g6M5Gx
 ADC4Xj4oe0DjrfViDSCUUjxZo6MkYZ4RzkIiqr5qjcpv/Q6l7ius598nsTAL6TcpPFeh
 ZskOZ07dftkN6fQVJH6oJi/1+Ld3t7x7/uG0eumhhNONDPMZHgli9mwHfIE3WdPs0xTq
 C1MQxs0CM9WuPn5jWbfwen0LoxtuwB7psCVoMsE2/VxNJMjzPkXgbSiiPnUoGN6gq1a/
 pYRg==
X-Forwarded-Encrypted: i=1;
 AL+hErG2h5syHhmXD6uinqyPhPUaNNUBIRKw9oLU5xQqPv4z2vlYykBLalywPNS54ScdKwAtVt5DFfYn+kI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+D+27mBIkaplH2pM3PGUJGdfOOU6Uu5OF3QJRHg5hKZAztyJoa
 UU3ITyctJpPJrcMNhmYcObcEJnRmbjOFk2tt+NCEN4Vk5q85Tem6yT6eUPfJiyElxZYkvXDLUub
 hLxc/GIsoTDhiSZNYfQ5SfAbVkZwZZ9pdbg9EsWeFBF8rTBf42X2qFkLlLF86kIJ2JjoxJQ==
X-Gm-Gg: AZFdTZcokLm0CBMqcMBJX2XEICT3zu+DluZktkLLiXXWRCNPseUwZfFZA3JXGVluZwL
 9iJXtGRWG31eCmcnktKXvPt7oVm67Q+16fxM6RFpr771adKOO3hhTHXTgYRQc7K2oTI39cIo4y2
 388pm9mqTQidnJFLGXnVQbNVJKFEhAWDDmlcuegWACkpqLsIcMHr2aNvNDejTa9nTVJqpXae8KI
 Ifnz56SYsKpTGp6lddQyf9yo9r5Np5wxtdPRe4NXZHvbEdJ4jKFBnUJtlOp9HgXuXtAEVtmyZ5h
 ZCpKkogw8eFxoRBB9aLulJu3pWuRN3n1Cqejh68bqJiWK0V2gBCuLsORgoDwy3mg8r3VV0b/14O
 UXpsgZxGnzG1ujfdQDg7hDob/EZl84JR9KbGnE9VW3OWivJtXTnSz+RYiEMMoSAAFEgaqtX/lQE
 JjkftrkJIwkPS1k2UowE95r+oEHYxK/RtZjKayVgU=
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bb88822642mr847435105e9.31.1796133641732; 
 Tue, 01 Dec 2026 06:00:41 -0800 (PST)
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bb88822642mr847432745e9.31.1796133640437; 
 Tue, 01 Dec 2026 06:00:40 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b39b6sm946486665e9.12.2026.12.01.06.00.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:00:39 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 4/5] drm/verisilicon: check old state CRTC in plane
 atomic_disable
In-Reply-To: <20261118153448.375639-5-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-5-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 15:00:39 +0100
Message-ID: <xlv1tskxp0c8.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vgtddH0SmzmgQbga_9-NmGTG7ABl3J0h8yAffMpZotE_1796133642
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

> As atomic_update hooks of both planes would utilize atomic_disable
> functions to disable the plane when it's set to invisible (even when
> technically enabled), the atomic_disable functions need to check whether
> the plane is really enabled before.
>
> Add such a check to prevent NULL dereference.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Fixes: 8c4ae2189125 ("drm: verisilicon: add support for cursor planes")
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
