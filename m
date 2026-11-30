Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBB9606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T11iNmMA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D8ED10F19E;
	Mon, 30 Nov 2026 15:15:37 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D62D10EE77
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 10:25:03 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-53644ab1f7bso91133951cf.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:25:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796034302; cv=none;
 d=google.com; s=arc-20260327;
 b=M1RL6KCYvNdaKceC1frNTVTMAB4kXO1xwBSxRDM/TpDhNa45Vzw0vUX1h0YnsxPLf6
 yCU2Q/TXXX8LoGvsyHYoJ2eEM+J7EYv42B/CnIWnJ+u00/BB6g1E5UCHKVR5yCSM7scO
 N+TpMyLFfiwrjCs7ftDczE5vmRwhbCdksgOFs/o522lBMKlFIHQZtgNFd13CLiDFEbiw
 g80hCd+Nbe8VQPunZ2gLSyXo+MlJZfzOB0BhMrXM4vtiZdPvijsjZHpN1gSKIwSni16L
 p9gh9t0rgpGMrpTV0jGwf7EW9LyexmzPqdZj9dYnP0ljKr2172l3BvUQHjV6fSK+fikD
 r6tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=WqyY7qNK/7ukLuSv+WH8rCzMTPMlC9zQNDEBkJEQfBI=;
 fh=zGm3iP3ncoDSZYAQjPBWm8+Lzo1o4SakxatJO8ZAXW0=;
 b=gcM+8WqWOeNiFfTxxRzamURAEdv9mUwS4yLVu7psNraKXWZR+9F6307nzOSsTxY1VB
 lsn5iObYVr/MDADqku2orMDJr6+MS+xMmimM0NBpYg1dMfD0JyYIxhrRj3QxdjJ1BAh8
 ekBJlsGY4yCxWVwZGFv/Naj08jlJZqei8ISHHssrXHq5YpOs3urFCYNd0uu+kHvju6cl
 gyo7zFH3PiOXe23SoQDecWfDxjKSWcrg2OpzUErzfwLUqFy1j3aATJe6H6WgHuVRDkB1
 phGIKWbaFV832Oc3J6s/Zou5LXu7aRBVPW28KWAKHEoMbb9jSj7rV0XBpE+3V9o78zJ0
 bjfw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796034302; x=1796639102; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WqyY7qNK/7ukLuSv+WH8rCzMTPMlC9zQNDEBkJEQfBI=;
 b=T11iNmMAjSiMrUyvFkaokXCHVaOOGkRWrrrVgFTrxy2v3JrLdxta6jSojH+QNHVYQt
 AbhQLhkYMGN5QEZj8cQn+oALbuh0WkV8CkmCR4xs6YReSonLOmOCJwqOuAGQCpzQOmFR
 0xIXTWnNrvKH3qBFhAFNzZo3FuKVj1i/oTfncnq6nS9ggbzwWj+tWHi1nii3+6AtjIep
 ZhR8oInaEPlj3//lDQoA2yjNWnoGFIhiJDuTh+oLqIL1w0Cpo3u5344kbud6koD5THzu
 VXiay11Z9aqenve2LCebBB6QR2QisG81LgNTFUnHmFk+tGhOLxUpZE5mihJmiEA+phHB
 qTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796034302; x=1796639102;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WqyY7qNK/7ukLuSv+WH8rCzMTPMlC9zQNDEBkJEQfBI=;
 b=yGM8Nekqk4SX5jSZ9t2VyymxZSWMyFg+umUXvD9WLFqyK+52B02nwBDrklnNEUYxEY
 ijOzhjYp5mRlm1F3zgKgQQiorGpqjbMped8a5tQKlBba97QA/hO41Oi1RVIb6Cn6VFk0
 FF+RQ+SNTOZpuqUrRaBXTAkdO8SOc8QFBCuJpVbWHyOtwTtaW9lEGNtUGpGTeGwX+hkX
 hxCdv5WwQsIAEdB/LW22UWxa8LbZt0Q4/vb4GjCSklpWDW9ySlhjX2bcxU1+LA1DA2SB
 MWEL8GWxDL8/jQiduHWCrg0EG8GQdiZw60C1fwFRSwvyOqJWOzXt8sP2h0IVqlAp89BV
 5W7Q==
X-Gm-Message-State: APuU4Z/OIqEfYwTfIXvzL4ERIN2HRWXq1joKqfKrXMcw3PQaw5b4ufGL
 t5SjArMjIPvVI84T9KtFC4LIiVILNM/DvQCR2EsFRuwTCFuSzTX2HNh44ONnhlIx80Z2XBe5WiX
 1S6Ypa94oV6bjktOIAvTEaJCPwVd8B8k=
X-Gm-Gg: AZFdTZeTcLBmX6yE2BZ2PkZ5a8wuqpPRfN0xpCuZKDyqMb2wH/u0WzCTRVpteatJ/9n
 wEvBlXGjZYkRfnI/0Grn+kcKdKqPltTLK4KP1EGtY0x3oVMmvrx+ih4kaM/ognB8lCcFHH1S4Y6
 qDaPX/aNYFiN9HCCtZjJs9vS7EGGcpLx3qZe4+OmfB0ykaVXN+8FaW950lvZEWmkKFlGolu8krO
 QdRDOEdg/nWxsA6BvyfofR1/d+f9sXa5rbAYKDcZrSKf4nRpGhnv23SZsoEPnRK64muOm/uU4gD
 r9thBuAN756kEf37vPA9sjZyEqi/BX/rRoIpB3eRIAAsMICZC0sVHXPymsy+BE651emZSqkE/Wo
 ccI9UcnqxAA86eRIkx/jd3YASt2LcvQ5WJ66vtK1Wk8hKa0+tZ9R+/t9OOKvJXs/IgQ5zpSEs7W
 jeELsF8fKhUF4ti5u2s14=
X-Received: by 2002:ac8:5d0e:0:b0:533:972d:ff91 with SMTP id
 d75a77b69052e-55d76a17705mr611549751cf.26.1796034302036; Mon, 30 Nov 2026
 02:25:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAGEQorPo=UkuF-o5+c7exvXzaj4uudM_f7ek_6GnSumMyYngdA@mail.gmail.com>
 <1f0150e7-4f59-4b51-9641-774b403e8859@gmail.com>
In-Reply-To: <1f0150e7-4f59-4b51-9641-774b403e8859@gmail.com>
From: Zhi Long <longzhi@gmail.com>
Date: Mon, 30 Nov 2026 18:24:51 +0800
X-Gm-Features: Aa3M54qt5oylasLaZ-DrOEyLGXXL6L8uN0x_W9AnGVNQLkMqD-mFq_tAxeB9xgc
Message-ID: <CAGEQorOGhEMBjjaBWnwbAHHxuYp2KHr02zD1MixHCWGnxcXMXw@mail.gmail.com>
Subject: Re: drm/spacemit: K1 DPU and the K3 display series
To: Cody Kang <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cody,

Thank you for the answers.

A short update: since my first mail, the panel works on the board with
my local K1 driver. Touch input does not work yet.

Because other people already work on the K1 display with SpacemiT, I
will not send my driver upstream. I will keep it as a local patch until
their series is on the list. If they want test results from a device
with a small MIPI DSI panel (320x480), I can give them.

Thank you,
Long Zhi
