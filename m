Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85B9606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bZNuDKI7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14C6A10F967;
	Mon, 14 Dec 2026 18:17:54 +0000 (UTC)
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2FB210E821
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:17:47 +0000 (UTC)
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-48e1d839ddaso2316571f8f.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797272266; x=1797877066;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GiEHJ+ODr1KObD70CpTDGtH9YXUGMSFdKjQcitstTwc=;
 b=bZNuDKI7K2ja5Bwxprrf5sTUDz3Bd1xWrp+Cp90SyW/G4tipl7s/D6C41kCpBvKa0m
 Mgrak78AEXaFYqqrASOnFVjUVGyRiHlTjVGlnmrbtEoFKgwOudjKgLh11YEf4dlJs84x
 fBF/x6UTEXmhaf5bx1u3/QJOlrsR5MF4Teve1IyDcaXgzn9oAkLTbJSQL3U9DdaKMTkQ
 sHiKI7Eibecd3ByGkPSk0kjwKzL57AQ1kP3g+wFKrW5KjZ0uk7Wro/YnuZURfG13DEWF
 j9OwHLMMpI/W3oZu9p7pimnJMjSYvsd7KlGkjdBmpk3uPXtJ6vVOtHF7nket00Y49IRj
 /NDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797272266; x=1797877066;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GiEHJ+ODr1KObD70CpTDGtH9YXUGMSFdKjQcitstTwc=;
 b=l91n2YIRHuLBRQjQPbhp4awNwQBTHS3e3Xf1ktVSYmjOi8n05p64lqcCTRD4PFvdoq
 gKtMbEWoyGtJ3pySGJ2nsflNghnmnl9f/5PPjb69u9VDToqnBweqZcWAKDDuO63TLdpL
 vQHFTJgrrGG7XicQhFNcXnICNRqQZP3R5jTO/skFOEDaBjP/DfAyWjfsTJVCQ7wPhLlE
 pgrI0irzm5PScUTh7o5pZdC8I7zWPUL94IXEkQ1jYQQGi3KaFgGU5ydCoy/VUi+opUSo
 srBwJlB2uR5yxNPerMl8zHmIFK19Cj67OHEjS29bYr9SsiMWTDirfvsGfZnSXS8o62wt
 TjHw==
X-Forwarded-Encrypted: i=1;
 AL+hErHGH0hQcbA0pNDqV1uXmx4pwl+oRdRx152s5zhhXg47m960c3MbQ/wYz8pVrvD9d1Y094UPW3UDAv0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGcDV18vpSCJle8QghMrj4DKm4H2pU4LZNdM83XSVIejIBEstSW
 P4KUgkERYkMtMrUY4XzPJ7D/C45uoQmQP39ngKUHkLsR8CnJapzkQk9njbRmOuKywCFPLMUIzqG
 X9s4TSuNfuTUxWGBu2Q==
X-Received: from wrjd4.prod.google.com ([2002:adf:e2c4:0:b0:48f:c51a:3a5f])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4285:b0:488:7496:15b5 with SMTP id
 ffacd0b85a97d-4e4e837ecc8mr11878910f8f.47.1797272265590; 
 Mon, 14 Dec 2026 10:17:45 -0800 (PST)
Date: Mon, 14 Dec 2026 18:17:44 +0000
In-Reply-To: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181744.1219519-1-aliceryhl@google.com>
Subject: Re: [PATCH v3 0/2] drm/tyr: unmap regions out-of-sync with gpuvm
From: Alice Ryhl <aliceryhl@google.com>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 sunke@kylinos.cn, Daniel Almeida <daniel.almeida@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, Alvin Sun <alvin.sun@linux.dev>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 13:40:33 -0700, Deborah Brouwer wrote:
> This series prepares for the introduction of the vm_bind ioctl [1]
> by keeping track of regions that may be out of sync with
> gpuvm and allowing these regions to be unmapped.
>
> [1] [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
> https://lore.kernel.org/rust-for-linux/20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev/
>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>

Applied to drm-rust-next. Thanks!

Alice
