Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6085606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hA9IyTYM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B91510EC26;
	Tue, 15 Dec 2026 01:31:38 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A17710EC26
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:31:31 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-33c10faf6easo25595eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797298291; x=1797903091; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ExBruX/LrCdHXvLCg6O9gyiLv9r5swxVnbVMeLqcoHo=;
 b=hA9IyTYMy/jlyxV1ds65OHXK3TB20/R4hCH2ZDkVQ89L70aoVaypVDLkhREUa0qc1r
 VotyqHnVYigd6MkRJqMox6FFfYiI0wXkjcJr8iJl418yW7mWvT/X3n9NCptt5XaHYCRa
 qSGvHgQIPRFLGPmr85LfaAbsUqOLr5PixxcSuwan8dLx1aJh1u/F/bDVXybmXdJRoyAg
 i7owRNCQ6ugAu/ccwldz9x44xYSufu6gYuO1R64hxSDGrzL/a9vXPh4pUvDrAhsdfY0e
 VzhdtawHEKDJjmVGAg48dKz6cHk2ERpO4JvIG34qXqu/P/+Ar+ZYhdb7imnKoCrdid9U
 KdeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797298291; x=1797903091;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ExBruX/LrCdHXvLCg6O9gyiLv9r5swxVnbVMeLqcoHo=;
 b=NWC05dkK4ZgwsACW/vICdtfiA1+SHhETYB3b/vyTwNfxKa3CIi2+2Kf+y3Lpaaw/Ng
 1DLL/BqbbLOplZSbn8v5VczMxzzJdQV3VI9v+zIcEZ/ps4V2I2u5zqHCJE1EqXN/GpXL
 /4dAYT/gKKR0mXGEuwQ098SNZSOnc0hUvVRwMtDkPp+TlkM87i5NaayTRFF4y95DDPrS
 MouDi6PYNcDC+cbJOQhpez29Dy+YQyTtMulUPTvd2lVX045Q0+v0dRyal1bmbNrel2KC
 VjMADrPpS8D8+xj9+/0iJyZWSLPuk5gBkVNrMkpI7jxTP9MP4fG2VX9aN4wHVw0Hyu39
 G+6w==
X-Gm-Message-State: AB4q+uHqh0SW70gmww+PKQxGNjozyfsNfU8hAIdbFQHInjdBE2ZbjZIP
 v95bFsRlKm5QMIWSkfDxEzQ29vBVi2+pxriISffe88SHRf/uEoz+gbTT
X-Gm-Gg: AZFdTZeWj1IjGAE7f06p8wMUIm+Kl3cBek6jx0PwlSqRKnhVo8SnYG+5dF/4QYidUMK
 JFhROadt7Lx7Bmt1G5qFCHOKX4WINkbpxH4kVWE66hnwLI3oBTZwVx2sGvk8VGSmYHFEJLS25Hl
 kzmCLLa9ZkJEtIQeYPYECiMJTvRKYUvApnpbBO2u8JUTwuXOoOAGBiByL86XxX0lYbzVklYMReu
 QMK18GKlVbNlR7M5LbNmdXpHFM2CqIGDPKBOhi38u43D/cR7+IODBVIBUQrfbIBsFDzCY8EJyo5
 I5yx7wznGbM/m4kIB5vm60EPIPWRtyz7qFynB1uFguCb0DofeTmoUsIFFZ3VLs+gIrZxfELTq2x
 U2y6WrcI6dpGYT4zGluerFEm1JXUtKXRQRsVzdbwdxliJ/oteykecjOSEo+/7K/MfGM3Jn4xcjJ
 4w4dWzu73IK/PVTXMxb4TfjdGd+RYCJ/yctWCBmOuyNZQELcg8SD6WYycvHLge2iE9JJphvJwGv
 SZVu1HDTKEpxP0cnzYrpi0ln4Ra1oyC5bw3ovXVeEzZ6+0kEwZkInZqV2PogyQEd8u/PtXJhw/3
 P7hXuquh+2mDqJZTk9o2Jc+KIgPrjpnltcWWQFV1VpmGuk1XBqQwwTbuGAhPtYnN5y+W7UnuW4s
 NDKMAujvmzoPoQoOi9PCdNmYu/3nugLdiDKc=
X-Received: by 2002:a05:7300:f796:b0:38a:43c0:9a5a with SMTP id
 5a478bee46e88-38a43c0b764mr147838eec.2.1797298290665; 
 Mon, 14 Dec 2026 17:31:30 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f7929sm852091eec.11.2026.12.14.17.31.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:31:30 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: airlied@redhat.com, kraxel@redhat.com, dmitry.osipenko@collabora.com,
 gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/virtio: do not release fd 0 when execbuffer setup
 fails early
Date: Tue, 15 Dec 2026 10:31:15 +0900
Message-ID: <20261215013115.46587-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
References: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dmitry, Gerd,

Gentle ping on this small fix. Please let me know if it looks fine,
or if you would like any changes.

Thanks,
Sanghyun
