Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1010606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5lSY5OX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD65310F514;
	Tue, 29 Dec 2026 10:25:49 +0000 (UTC)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18AB510E230
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:11:31 +0000 (UTC)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f71330bc20so45553545ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:11:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798467090; cv=none;
 d=google.com; s=arc-20260327;
 b=AODJAgx6vCD5disUqIjV18pwUD+IPLj803SBziMkdQNCEH0f8i1FeNhguF2Tf42T7E
 EeLiUr0A6smokpkomnWF+1oiB5bJI2w55BSI+W95TuyMYSZaftmSnBaUxeNX9wIa+xM7
 Yy0UW2FEDj3KFyy9rJdZZUrgsT4unnfIJmkXMYD66ICR7et1Fi0fIRcX0noEy+pHTu+O
 XEG2SfCeqHlqJhKK/280UQdGazQSjCY3RHo9E8Mhvuc8Z/DDfgCHtmfMqQA8vMHY3Fht
 5hhxkBuYtzq+mH7GQosjr1l9ooX4Qk0IcS1wPAAQOdhvc8w1u5pYiqJhJirQIwdp36zI
 9/YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=mRRkFvUAVRuiLgoEmLG57GmHvp6MwmlhSdgOIqqFTr4=;
 fh=M9GupUmkQPrmVm5j1BrJi/ACaYKp5TbVoQrtTAsAFGE=;
 b=PvOu1zFdWiRdoEllluLF9zol0VAlJByBO9BHUI+pPoxvuNsQmh1Smq13L6/fWtHdKG
 wGuulQ6qY5trHxBvkIOAHFraELE/N8zXcMwa+npI0tN2ajXkC8IKQwthSq1ONndPrLGs
 tN7yvIbOv1DkEtBTQvc7x7Mo6UvgwIwfOppTotXyST0n3EHkzvU1z5Ky+8hn/WciU4ZR
 oecB9r8TrSilyQ0IlrJSaEODkn/k/OGZyhnY+ROozX3pwqcUGiHnISBWxYiLVXX85Aql
 BgIe9FcMwI/pnPOcBjxOc6sziMPVHe3qyDN0lXs+KmSQ1vauM8EYkwAdN1RDWwyXnN9R
 53vw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798467090; x=1799071890; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mRRkFvUAVRuiLgoEmLG57GmHvp6MwmlhSdgOIqqFTr4=;
 b=p5lSY5OXFNXiBn35hHC3a4C04HTl5VhD2uyd4rdWrt0w009NLKBfRWCMs3y6iPzR5S
 Tf0iKAltAfPnmtEIwi/LREIQnELtzXET07LtQJxxOUbKTBGDz8vg3nXL92q1vn3OvIML
 cI/h8UAWIH9co+ZH3h9gQ5HTYtX851B1/GbZ5jp4wAjno9I/aiHpE+TTwSu9GGlfjmr4
 QreWg8Tf2Yhf2ueHhprLG8xhqAz6/edTfBa37R/CBmiaANdMB5bAmu4WHVTa8uxnblTQ
 XqA6UZXE5sWnE1tiTEmqM9tg7kAlS29XaRyUW4P8pBEezX36V0cAYpdIhFUyFemnosIB
 7zzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798467090; x=1799071890;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mRRkFvUAVRuiLgoEmLG57GmHvp6MwmlhSdgOIqqFTr4=;
 b=gDTYXiUPI4bqeW7ha3GgNrZziTkuUGSB3wxvT3O+qY7ZrOPnzDcBVTacdjKPN5/grJ
 grdXNOzQLlApvdhjfJUN4REOruai6gfN2ZrZlKHS+ZkNU+hkrWCimhk2jYZDrvyPF3KO
 U0sC63xTRg1OLcl555Vh4bC35i00pdEFPBcYcmpopPJasV/CeRIGL3zkrtSEsspeP2A/
 Cp9vPFB7dOjXD9KkqM/4klhdQU/by5Q7T2BK7y2C8UHKo2JIgphFN+B/ie48O0CNi1EN
 PM8ZvxaXz5QprgjqBL4j4nmh3ttfrMX4TVtqVi20bn7gv6opuM7lAKsjF66hZMzQ1/Oz
 PBgA==
X-Gm-Message-State: AB4q+uGmSQm3i6vq2mZS8Yf1Uq/3zEEOvzclNu0R5ZjAJSo1M7br3h3t
 IUuQV5+WSxv8TtOT1LF6/NmFlh1DmG5jASTeBUKIxQI6gYISz9AKjNcDRgsxSBOiLhpuTuNh729
 ZGqFjXMcGWTR5GOebNS6Vxd8bDmGJd40=
X-Gm-Gg: AZFdTZdUxiStmd51ZXNp7n27LRsYJMTqPNun9eVnZLDRF311CKHAIo3UnYlX+/xnxKh
 Q5cCW/HhpxGGMrAcY227nKilU+5xvZclX73L/JvTZPdRMrSN/omslEotBFkAcAbci1KJHxeHsmy
 cs5NvqiCU/SXLNYprVappzG2KjGzsQONaLeMDR//9tpGYfhfQKCDBC9CWgzEFDYhq4uYAJW/Dq9
 IlTlIrRdLX+q+TFqVUDppMxBONhgZBeg8ra6FojQRIKIISVR7G97wtiQrEINq/t1XlPu/DTMv6f
 8bSbG0oLpveZ5UWMwY94SNcQCNGgZfAlVtrK3NhLLFxe2pXyfvnbFKLQ7wqhal+N4kBLgrNYgOU
 bdZ/2zfptnR6kyGRWUOiO/DRhW6UsXZE+Bog587cSKr1jf72vfnHiPx0e7TA=
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id
 98e67ed59e1d1-3bbf927da8dmr12305446a91.3.1798467090478; Mon, 28 Dec 2026
 06:11:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?0JLQu9Cw0LTQuNC80LjRgCDQkNCx0YPQsdCw0LrQuNGA0L7Qsg==?=
 <vladimirkrylov800@gmail.com>
Date: Mon, 28 Dec 2026 17:11:19 +0300
X-Gm-Features: Aa3M54rhxNnC-DBk-D7pv_r-SiJ9SHsyen8iRcrU6N2tUrcjJR00trShnyRvjDE
Message-ID: <CAFM6pFWS=bQnFj-FbzU-+RvKkg73n1tz4ns81D2pXJgfCSqggA@mail.gmail.com>
Subject: [RFC] drm/virtio: Suggest design for recovery from GPU backend
 restarts
To: virtualization@lists.linux.dev, dmitry.osipenko@collabora.com
Cc: dri-devel@lists.freedesktop.org, kraxel@redhat.com, airlied@redhat.com, 
 abubakirov.vladimir@h-partners.com, skorodumov.dmitry@huawei.com, 
 "matvejzenkov354@gmail.com" <matvejzenkov354@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:21:16 +0000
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

Hi,

I am working on the following feature:

When a vhost-user-gpu backend crashes, the guest virtio-gpu driver is
left with in-flight commands, fences, and host-side resources that no
longer exist. This mechanism lets the guest survive without rebooting
or losing DRM file descriptors: if the application supports
`GL_ARB_robustness` it can recover its context and re-render; if not,
the application is aborted and the compositor is effectively
restarted.

We have a working prototype with KDE plasma and kwin_wayland. The
current implementation consists of approximately 1,300 insertions and
450 deletions.

Design
The mechanism is split across three layers: virtio-gpu driver, QEMU
vhost-user-gpu frontend and Mesa (virgl) + application. Currently only
OpenGL via virgl is supported.

QEMU frontend
QEMU detects socket disconnect/reconnect, reinitializes and validates
the backend, and raises the config interrupt with RESET_START or
RESET_FINISH.

Virtio-gpu driver
Reset is generation-based and driven by config interrupts: RESET_START
and RESET_FINISH.
At RESET_START  the driver bumps internal generation counter, fails
pending fences, and rejects stale work with -EIO error code.
At RESET_FINISH the driver resets the device and queues (with
SET_STATUS=0), revalidates capsets/display info. Also (for some
reasons, not explained here) reissues create commands for both
guest-backed and host-backed resources with stable IDs and reattached
contexts; host memory contents are lost.

UAPI changes:
1. New DRM_IOCTL_VIRTGPU_RESET_INFO ioctl that returns the current
driver-local generation counter and a reset-in-progress flag.
2. New DRM_IOCTL_VIRTGPU_WAIT_RESET_COMPLETE ioctl that waits for
reset completion.
3. New generation field in DRM_IOCTL_VIRTGPU_EXECBUFFER.

Userspace supplies the generation obtained from the new
DRM_IOCTL_VIRTGPU_RESET_INFO ioctl, and the driver rejects submissions
whose generation does not match the current driver-local generation
counter with -EIO.

Mesa and application
Mesa detects the reset through a failed submission (-EIO) or
reset-info, marks the virgl context lost, and reports the loss to the
application through GL_ARB_Robustness extension.
While reset is in progress Mesa rejects old-context work and the
application issues no rendering.
After reset completes the application destroys/recreates its context
and re-renders host-backed contents. Non-robust contexts wait for
reset completion and abort.

Best regards.
Vladimir Abubakirov
