Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6C5606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqJh9Ue0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B1D610EABC;
	Thu, 17 Dec 2026 23:02:56 +0000 (UTC)
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com
 [209.85.210.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CE7F10EABC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:02:50 +0000 (UTC)
Received: by mail-ot1-f41.google.com with SMTP id
 46e09a7af769-8644e5ad2cfso171783a34.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:02:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548570; cv=none;
 d=google.com; s=arc-20260327;
 b=Yit3VWpO6qqVf755zzP+REzov6+s0IsF12XaYMz4zYs+mNo9oapCU/hX8FDVeJsLe0
 De8BXFutL7tlXWT97S092RiNVlpXb/FngxWRU0YVsfw5FILuTSL2fOA8UbMqjozUgnjI
 pNSi2y+6nWmvvylFd86kXjm8DexAL7hKhdY5jQCUFp+TEfq9J92yb/cyDBUoN6ChojkY
 mX4NkwpM2NvWOGFOrnNiSeSOtdseZwZvlMRWEoADl6PfKMYWeAITa6VhsSd5oZeSqWdB
 syhD+H+CybzTrOLjGODQDDYFbUfk9HlY2Rvb2rO09Xc8FZlk4dvZbwqcQVnzvLPMoTbz
 sAtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
 fh=xcvNXWbcPV0unxaJwVZCnd+fZJb34sm7BTmtc7i8zu4=;
 b=m3RPgcsTWQZvN+5aY/VJi91/UA5XnkGH8UXmONH8dqCWfPlYs0kg2+V98d2wLqvhuN
 pxOn/1coE2UZZAsOKVw9UsC01rKdBRfke7iVU9iw55SIcMCrksNSd/dON/FkQ6k1cF87
 yuDAWGam0bQ9zVV+3mVCQAcPXDj8w+DQiANMaDvfwmA1FE4JYAM71LRIMiIxODLC5K6B
 eJyi7nC80C0H2TyQspNsHYs/Ok74q2gua1jaKB2GV+s42qvLQe0FSM/XmNYUwZmquaai
 IZf0t+Zo6NneyeseCfw+Qc3C2dZDLbggbTeQPQlbdROxxXLpjRtzz7n0s2t0YdBE1uoU
 T95g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797548570; x=1798153370; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
 b=oqJh9Ue0FH94lRd2Rte+ataDFbMre6MNGVIPr9ocgh3iwFSek4N2mYS4D/6WztAlGw
 66b6n0/2R0BRLRohm/L47pVHBw0f7xsv1sdgIUMv4Hibu9N2Q0rRwX41w2N4joSkBrQ+
 ZvKnHMGS3bZal61LiZGGuAP6BxHnBE14r+4Z2oGEs/EJTWYx2ojRCLLOXUEPMBtjzIMP
 jIR1CRkIo803PVhZC8sNl2TC34xP7jsJfKMmZ5Fr5WfnXpN2Cyuk9eTacyvAWAOovgzT
 jbJ1QSSQV6kmvW9boeuz90q0z22z7Ue/HiGewMDkuWiSYwY5yaOl4tbLa1oAnHm/caS4
 RuYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797548570; x=1798153370;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
 b=OF2ayFWeLtk8iAeb/cWlYuUE2u38SJtJyLGEQg9PbTtJ6l537nwEyrucZGsp7rnVv6
 PjKlTh4TsjDViuK587LvbDJ+8IIXinZuihw8l8UT+KulGZlb23JT4w8W0I304fiBJoCF
 A4nuiK5fOarKkyfRxG6t/dXatXoHXkvwnpvoZJcb6nQtwJB/INOHwZU1Gtj1p5iAyHJz
 4RqEEWdf7TXa41y97WY3SIHP1PEVSj6IGUBQC1VY9S2w+Vu7A/PLjYPJFjK59+BEFpsO
 hZN7BcqQzYAl6i/tnHbQsghc4PlYcrRHE+XbuUHlyIgl1AizY4pnesWcYNXpori7e4m7
 Yy7g==
X-Forwarded-Encrypted: i=1;
 AL+hErF459Ta+W114iReYSZK2qMRHgJELRv5WBNFSnfrIvxXkzaW31PgQr7g8v5NXHPscPEC/jldii4ZQew=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFqKeEXOy+Sj7fbx9Gwm3DlP/4cFupWw3qA9Wjgc1oLKI0dWcfl
 Uwq/yaGHZCTVQ0QKcwoEKzguKS9zk5Ok4DFrtkUTPCNoi0HR32nYZ0oi3H3xS/2Hy1v0wtXWePJ
 B6/lJW8D/b7xh6qXT6a+i4uD78OdRY0E=
X-Gm-Gg: AZFdTZeBmE74nASo90FYVIGHDzbMBqtgx42ElzGw01GRpfJqXN1H/szJrmMQE6ZA2t9
 JPYXED4xEDaRjbkcVlb2INIxwSS3kxmcJ7ZdPRswcK1HJLBfOmAEzG1QY959/1Cndk3sIAgm270
 Yn02x9j2k/rCdgHT3eQ2EnJS9WwYPTyGHU2DQsKR0c9404Lc0tvj+wLqNVC5hxpprFvJ1P9onqe
 oeeaAXi1wcx6L2Diq8B8oqRdF6qbrqdDJ4qvECaY8aEta8aoPcqLFZvz+ORutN6pMk8Hep9pIwy
 RWA60cDS31vaeXtxRYOem3XrYNODRIQEkkKbx16ZchvWsNi7CQwA8o2xvQY5FCet/zTuDe3eG8x
 4NBMoyYrKx5H3NAdvtR21RtCEeoHrTbdYU1ixrI2S5NgHXJqwS1m9z+vFtAIdo7BeJo8U5pvH2j
 Fk0JBDsqiXlG3RyKyt6VKGcH194awSw1GyHQoQw0bQSb2hr24TKgTelySFZ/JVTMFF0mi1SjLLm
 PmstOHlCA==
X-Received: by 2002:a05:6830:2b25:b0:863:d804:ec11 with SMTP id
 46e09a7af769-8663025d633mr4592896a34.0.1797548569765; Thu, 17 Dec 2026
 15:02:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
 <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
In-Reply-To: <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 18:02:37 -0500
X-Gm-Features: Aa3M54oCfQT7XwlFcW68a4-_X64DvTaRE2NJgSxTDIhBDIUfK5jjzvjkkKKZaBg
Message-ID: <CADnq5_NK4q0wLFZi-v8M81aiV+nCOL7qz5G+ZmTrFyrOO_sKOQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/amdgpu: count both wave limit writes in gfx8/gfx9
 compute frames
To: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Nirmoy Das <nirmoyd@nvidia.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied.  Sorry for the delay, I'm way behind on patch
review these days due to the increased volume.

Thanks,

Alex

On Thu, Dec 17, 2026 at 12:05=E2=80=AFAM Eren =C3=96zen <erenozen@protonmai=
l.com> wrote:
>
> Hi Alex, Christian,
>
> Gentle ping on this series. Both patches still apply cleanly to
> amd-staging-drm-next (e7b61e848adb).
>
> Thanks,
> Eren
>
