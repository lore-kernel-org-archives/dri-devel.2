Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6D4606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+2xLrDc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD2A410EA59;
	Sat,  2 Jan 2027 13:35:16 +0000 (UTC)
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com
 [209.85.128.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE22010E402
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:35:10 +0000 (UTC)
Received: by mail-yw1-f179.google.com with SMTP id
 00721157ae682-8b92f9a2d8dso62359297b3.1
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 05:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798896909; cv=none;
 d=google.com; s=arc-20260327;
 b=Hk4wDu1GHjnwaRJq0V7RCflCUWs/VwcnrFnBlQE0tfhUZVTp+Tr/MiYvN0tUowG5kM
 CVw7nydHBWcGiuNJdpncqBkn3ZXDkShdBU5NdNnnawF32svn+2eeYBdIj1SQrTPJKUEc
 +oZssq2dp4cS/4vzerl4LVrAeeFFxVG/6wKshavec9lfWusQWUOqM+e28Q13/Q5Im+uE
 0/9TtWH3b2zkiSD0Qlf8m2LNhjRgab46SiN9aROIDUJ+hic8Qb7HgaK847mJL2ywrG/J
 cNTgyzl4+Mq2mggwpT0rOMypd3YWy1f6w3QMoZPLfootjqwwG1dfEtJJFKF1w0HsyNiZ
 qcnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=m5e2lcq1WPF4u1OT06qMjDq5tZaZ3R5eei9Apb2NL4g=;
 fh=YriQdl2X5LbjnnAYi4/QM2X/6MpOgfc+mGWKpf8Terk=;
 b=ASbhx2FN+tEzrTMgBNKAk4bwHdAZ5aqvEyOybz1BtqfuQgjc6kxf0qhf/ec0LCfhuJ
 U3SOBhS12OsaD6td9IkTwEzS0P+8c34/yCq4mz84zVTbA46SmbXQEXy2Z6SQAxyWtzUI
 8QVd4eS9qzGxDEQt/6JW4Qr3ZyfHlh4Orzo0xhNlusi/hnsD2LjL55BMy+VI1Mp47Gc1
 TrvFZ4FLgME5jHluto2LyEAY4I3KGu+LYe3YrZS05k4FaRWtPfMG1lR3IDQzH4qo36uR
 l441IqU6NSw+DTGvSDqyqQwVSWiz1ddeQqzKms+5mDoS6QY4/biutlhEHSwaWVxY8Dz7
 0zhg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798896909; x=1799501709; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=m5e2lcq1WPF4u1OT06qMjDq5tZaZ3R5eei9Apb2NL4g=;
 b=i+2xLrDcJPyxOhGAc6RWWgj8QS5ZgS3h+XvGlRVGfTZJCPipI7oHdcG/YBCaZFUyfK
 oKG7YzbAMiDq9PTalZR8m6UZ1hyBSK4yt+mSrgz1qt8qTbYS+BNFDj0RIOm6akmOJnnu
 Ku9O+KuqrBIIK2tMJ/q2uplyF5BW+h4P34icW8ofkWZ1l+QhpH7qFavPSQ8kgUW/3sep
 yR70bO8x+yAWetgIe0T9aKfu11Gelvrx/GwUbwBEyu/03yokph8VJjn+wEMYSI4vjFKu
 dLsxXiRSdGksXuL7QopuAp/28y9OoPguNzmpeg+cs4a+IclVJMx1MqX8CLKWFhu341SG
 j9zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798896909; x=1799501709;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=m5e2lcq1WPF4u1OT06qMjDq5tZaZ3R5eei9Apb2NL4g=;
 b=vBpT8wZLGB/yM6VduZki8zJIRRvrO8RGRvj8geB17atvYpWj1Dpf88iomdlVlkpWg9
 hWRDfdMlpnRVyxLgQETTMOGVPPGqMzw6K2hkS4tO++E6xPxkYFtyJEluemCMggJ8EOr8
 RH5ERUKdot2NEdSt/hnI28cqWMBuabXF/BX74qWix52okFAPVDEjNAKdWUR5fzae619f
 qKN3TiPpQaAsTR7fYPdwqMi/KudT5uyo+3seKOKGrRz6Ly/bKisRkVj5xdcFZm5t2rQd
 si4HydtpMdtPPQt0Cr9dHMMic2irjX0y+Dn2Bkh1c2WeUAvXcJ0qrAMDMTV7iBIHCpeq
 aujw==
X-Gm-Message-State: AB4q+uGCLmP91Wb+L8FlpWOvMlOhksx5a1HyL4Fab+h0qfuxM9nq8Ezx
 Sc+XOnMZIqsMBlWtwysSZ8Toc4dsVsiLLxTE6tsB4iMrqrNDrEpRmuTPjksZhcaQWnX47Hfyl/R
 Obe1kxTnc2s+bscU+rfyzd1KEC3o5JEw=
X-Gm-Gg: AZFdTZeCWEirV4wdyRyQ6Xp8og/HzAui9phm37xobSWYiD6On3rOeOCTTNlkjOPiKoX
 6onQ2Pw7ctWeyg/ZlGfok4FWUtrs3qGzfWdJ/gEMeyYJJLceexO4qOiI/doDYB+7l/IAk5l1piV
 jHBchJavjFX2p4MqOILKm2qzmaCNpXx4Wq4AxV7ZPOqCm/urlGJ4s+/W9x+82a5L/7pxOLEpM3M
 Bo2KVTwtaR672GeIl104kVQxVTysQ0bQhNRG51h5rYcw4Uc7pNYX+684RVj6J+gt6m3MptKFKYv
 zSy7or1zGuhlOvkNUkrbsaJniqAGIzvEnvNjx/VZFPEhaVDNFKYDNNDsDfJFXYJF5+/W4ivSbGr
 S+6/GzaZwiteseXGHgvh9aoztj0gVNIhSHvT5AaD19ufyQnrrK8ktKhGGgh00
X-Received: by 2002:a05:690e:47c9:10b0:67d:b155:883d with SMTP id
 956f58d0204a3-68208a9d378mr6992736d50.16.1798896909395; Sat, 02 Jan 2027
 05:35:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
 <20261227-pvr-vm-bind-v3-prep-v2-4-fb534da51a76@gmail.com>
 <sashiko-outbox-289197@kernel.org>
In-Reply-To: <sashiko-outbox-289197@kernel.org>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 2 Jan 2027 22:34:57 +0900
X-Gm-Features: Aa3M54qDlkFnA4dSvE4-XO3Ava6sFD_mTwYeJZM-lT6-ClTAxayYA89AxMWTpIs
Message-ID: <CAKbEznvRmQ5Mcmbybadw4V8DfJm9vtMnAGKFp8S09PcoRcn63Q@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] drm/imagination: Fix UAF of GEMs freed before the
 MMU flush
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Low]
> Does adding struct list_head unlink_entry here push struct pvr_vm_gpuva
> from kmalloc-128 into kmalloc-192 on 64-bit systems?
>
> struct drm_gpuva is 120 bytes on 64-bit, leaving 8 bytes of headroom in
> kmalloc-128.  Adding a 16-byte struct list_head grows struct pvr_vm_gpuva
> to 136 bytes, adding 64 bytes of slab overhead and an extra cacheline
> zeroed for every live mapping and every map or unmap preallocation.
>
> Since bind_op.unlink_vas only needs push, an emptiness check, and a single
> drain pass in pvr_vm_bind_op_unlink_vas(), an 8-byte singly-linked next
> pointer (or struct llist_node) would keep struct pvr_vm_gpuva at 128 bytes.

This makes sense. Not a bug, but a reasonable improvement.
I'll change it as suggested in the next version.


-- 
Thanks,
Gyeyoung
