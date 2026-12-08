Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6106606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yo1UK7oe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D3C910E402;
	Tue,  8 Dec 2026 11:19:35 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7FAE10E5E0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:19:28 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so3706109f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:19:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728767; cv=none;
 d=google.com; s=arc-20260327;
 b=nIX2GcQVFRjdsvhNuJRRInX/I/o7He/b/FYKDwGhCmShgCVBjLcbSRpHNsza58QkMO
 GDekA+PjXApd4PuciRTCtanYcVZuz+3+Bnw5WiCD0nl7FhIwmQEV3Uth6RldOWFtvc8Z
 30e/EeNeigrpJiJhVDvU2aEMzsCLAjDb4PMS1B1Jav30vK2rjR5axYVNRhshN25mA/hi
 1v7g/frtkn3H/FZS6Bo+VmCHVz5z6INuv7kJ0DE/64ISTvIibNrE+9ohGlbzT49GYkfP
 7agA1CShteogN+fsNx9uSnDbKogkCvwmQek0NUvnwvVmkfXMPIWuL3I82V21OkHh56lp
 4/ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
 fh=hyABPnHTjPgA4ttb3TynrzC3Xi+yuRlx8UyXJhixT/s=;
 b=aTJHLXz9feTceJgnxqjCDp0TVmBvzm1/x/xxV9LSp0OJCNBhzN7F7cSkvYP8TST+Cx
 dXffgrV1qcSSZQ9ZHgoNGsjDxvL5MvTMggM7eU5FWi8Aj2tVcOr0pRwWKGqkQd2m/tDY
 YHlkq1HiljAqldrx9hvAThQwTTcIBezWTLfsIpFfrDDmUbOYnVnTcP5i5ZcTgaEEIwYG
 fSUfOvj0YlAY6Z5K3pCCew0qpVsmB7eMpAVitT+FXSkjkjl7/b/K+odCBwIJWM7rDCU4
 CdS1wD1si6eVJMH2f6V1MhruZlx06W/Vpirnzbykgso9dVvsFsKMoOY+G0foRgg1L4yF
 oJWQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796728767; x=1797333567;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
 b=Yo1UK7oedM626v0gGPxKwT9KruKiyWfsQEfrhXPInUiqGmq7nbyHTRm0GX1xxDbtcq
 qSk4gexrC5fY3mG2LQQem9CY6mc4Ezbsu4ehoQBAfBkfo8IzRlRxN4yv8Bl+Il3kglt1
 9sHRfXThOihpLm7E66srikqcuFus08+JU6IjqlENKk7L4T5PksxhUwo4TIWRS82faXut
 r3XCNX6NtCsOaMl8fBzWyfmYs1z3QP8sW4/C5ja7KtXIaQt4UJzt6h8RIxjwCpgxfHl9
 GV3b5r4VV4yc5PX4bY2RlmFuYB1RoEEic7wCyqqUDaWE75ZQRa8bWC3XpjYJh752sXOe
 q4ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728767; x=1797333567;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
 b=Y8PrkS56Jpu+O9jPB2xvv6wCjftzFGu6wqaHCNCTQtWw1L9fTdVi+8UDtxCYpZyShs
 3y4Zu1K+lkgaI0IvqXVLyhPzaeg0X0epoP9ji3n22wVhNOYJ/j0FAhxTpqgU9EgqZk0d
 hLda+gb5OMGzpu6FTJHmIWGcztqTdECynbZD4evgyKt++nzfNEMlvIU0SNU2zRBzyb2S
 caIZTDZsxPUsgnJrcj8sRdA9ctdAku9zecS903rLtTh1wvRvaaUp6SwWxVC8rqv1ENQn
 0/+E6RQc+8HQzorKu3HMgq4J7BUsnhGofAYZQXeNBa7XJKEsWKdlkGAhP+lmcJg1LJqc
 545Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGRYSEJhYltiLjXFOBednsqq6kEjJvp/1T4qmNEqpcuZdguHXwHRy3U5dq7+9U5MGN3+9wXHgaM4a0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFZQFwUg0EHDjEuf0NHnCd/DiS//Y7iMp/zz1mgrCMm9xxWmaFv
 vSeqgCpB7guy/TQtB0sb6QmcMS2lF6LQIMPo+AdrcE0kyyHt+pQOC5FRqasbPh3RWvgjS78gVAH
 2Z5paB9t5HggxVFHPrN+Zevh0qSQr64xFMv7Cbxxc
X-Gm-Gg: AZFdTZdORcBqWVVoopWvh/J01QAvo+trKeW3hKyuGTKXp2pvOpPznUzjKSUxTzqh3Yk
 NviyeIMvyeH6vs1VHOj7Qi5bhY15avht9vF4FXJS4LsFUER3b3FkjJSyLQqWqt8Qy+6qwHsozBs
 jQy4G6XHh5qg9i1XzaKIv/Ux2dJ/xG2Q1Ptxlt42BfjJK3PF10SKT094PzMOP5ydfPTioEH4Q1i
 ZChkno/7f/jayDPj5HHnyLt86bm7GKBzJXClF8kpedYq6yd3aa3WtKGE4fTPp8zCR/QDih+VLk6
 eV0VCpcFVxOajfvfO1nK7f6e3t7AjxioO3wzOrvMj6bcFX5uP2Vxu0kDf91+KDqqhBJ4G1cfFj5
 UJWhhcjReuga1A5eJhQx81Nv6nJK/a9buPpi0ZPyEujb9O99MtZtq+xuIYb3YFoVbjtiEquASDy
 yGRMpcdlZs2g0GF4ZKYbP0VS6r97964Mhqo4GlYMJkIvWBQTzccz4MrVg=
X-Received: by 2002:a05:6000:178a:b0:4a9:dcdb:2e11 with SMTP id
 ffacd0b85a97d-4d1eae458c8mr28731388f8f.41.1796728766596; Tue, 08 Dec 2026
 03:19:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
 <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
In-Reply-To: <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Tue, 8 Dec 2026 12:19:14 +0100
X-Gm-Features: Aa3M54oRiibi9xxBv_1bqHCHMVkYf3zBRYTfV5y3unwFDQN-JA2GquNKnu0xphA
Message-ID: <CAH5fLgiG4XVhxJ=rma-dyb3+3T8ggaguZEmhOFNNR8a0eP0E4w@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] drm/tyr: get preallocated gpuva before mapping
 starts
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 sunke@kylinos.cn, alvin.sun@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 6:16=E2=80=AFPM Deborah Brouwer
<deborah.brouwer@collabora.com> wrote:
>
> Currently, it is possible for a page table mapping to succeed, while the
> call to obtain a preallocated gpuva could fail, so that an error is
> returned before gpuvm is updated with the new mapping.
>
> Avoid this scenario by obtaining the preallocated gpuva before the page
> table is modified.
>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
