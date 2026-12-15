Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE068606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASNqCwRd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 802EF112559;
	Wed, 16 Dec 2026 08:34:42 +0000 (UTC)
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com
 [209.85.219.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F5371120AC
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:04:19 +0000 (UTC)
Received: by mail-qv1-f54.google.com with SMTP id
 6a1803df08f44-921365696d9so7008766d6.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797350658; x=1797955458; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U42S2kVHV6+oMAUixSdcwVKeyDsNh93WUVIn6AYR1fs=;
 b=ASNqCwRd1M8qs8u454XDfyxd70U724NZUQKjKcomArODaBeQj1aHuORUwBQ6KhiiTi
 Ri5vFpUZvy5qGGMD/9tX/DcSKp55uCaK9I+znMwqlyU+G2RcB3Re9hdn0WKNf37btAIu
 Na56pdR/QitVPZExKRbHwsFDlTqes1x7Sv7dcmbfH3E8vLmiVQuPWVhRMq21z3L0pSZZ
 ZrdKPL0svF7ojV2AdF7SdbjsOhQ/a/TL/ItWJvnzouOcG706YwYEq47Xsarj9Iw6B5bu
 NNmB5ai8wuh1XlMyrGdx7RGFnMTVDs/uw/PoLPN1mhZR/BimNXeZFaaFgX4QNZy7nAkB
 h24g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350658; x=1797955458;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U42S2kVHV6+oMAUixSdcwVKeyDsNh93WUVIn6AYR1fs=;
 b=nZuk3n50o1glchmJhHZLmJcAluOeJkLIKyoJFsd/cPac/PRFBmN0fyEGHV3FwLX3XS
 muWyAXvkrEEFOj3RSPjko9DJtbpXfs7DZ3GbM5f44Vr/zZ1/UminPOCwDaYDVP525oni
 wBT2ayHW3eoX7kBkmtKb9gQZJlGD7wqFGhAMYOkJMXctVK6t9XkxRNGoWbqI+qlECCqG
 QbtqHL4wN1EWjTKcVFqBU5QqNv36/0RVcCmy3gzNb2sX913051X9DrO6vLQIwCNuRjrP
 61k4eRBGh63V6EtTHqMgacsoVE5s/DFEyPsFqtS6EOPXKSNRwdYOHg6+ZCL02VTf+ZMa
 YBww==
X-Gm-Message-State: AB4q+uFQxHyZhsKq2H90Xs/GXuzwnqCFbSJakMrHlu8hUh63KXip6Rfk
 fz6aSONzXSwykufIpJJEXonFCbyLctSHU8byOlOfTCoDL1IgX0PzwASk
X-Gm-Gg: AZFdTZflbHr8CvPLihMb5NElVcWkH1LP9huj9OCiH5FO1L71hDhApj5ZI21f/UJTT1i
 8WdcO0NiQOV8b6FkOZuy1EzcZOoqbyMFCCOMX0MwRPxNSnPST0PpOyDXmbwd3zIv+i2tHRbp45R
 LRvZYB4k+zH/um64gE2XxLe3BkoZGUYmbciPuknj+FV5S1f1FYhHm7tXcxDEhty7gaJ46YKJYmh
 MKGcCj+5zVFZaH0L2X4fvjt3Ujw44xhrYQSJbtxEaesF5Mtx2SUmTpUVkugTirij+IN87cq5Z/x
 nIiRcZNu5k7QsOZAPnXZjmJkhj/eMiUwIBXOQeZ8wss+dTGUfP4CSHFUsi8cYT45JYa9Ctp+4BU
 noo2jKhwfqrXgxhB4+AdvQlECs5ti2/CR5rUJ8PRVJdfXntEpnDX/fMilsexfq/6Jm1bxz9hda7
 xThXsWOP0wL1buZ9xWac1vtOJlOFp9gUkjQk0105/CdNpb3n5OCGsEzKW/VJyOq9xeU6elMJ6pR
 Bt5mFUybrlTbbY/tm0lhw5XyArjQlGlqaTGL4KgXZysuBq7P2jwZk7/cXbotMRqOGpjWk2iy3Wx
 4dkOfvMS1+SViX0lf3dxycJKt56T4Tg7tOUSOSPJs2T8ejRRl0zpR1sCWe+4ZAQwhKEl96R1cOT
 0nc1yn49x3xkJULzRURwsz9A5Ti+0JnZdBFz93DsFI1ahU26C+i80GRi4M0VrmkN0H0TM826G2U
 U2C9szR9a/
X-Received: by 2002:a05:6214:3d89:b0:921:2f46:6c7b with SMTP id
 6a1803df08f44-923fc077628mr182781746d6.26.1797350657843; 
 Tue, 15 Dec 2026 08:04:17 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924269d64fdsm13617466d6.12.2026.12.15.08.04.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:04:17 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 3/3] drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc
Date: Tue, 15 Dec 2026 11:04:14 -0500
Message-ID: <20261215160414.1777848-2-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152539.1736889-3-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-4-alexandre.bury@gmail.com>
 <sashiko-outbox-269990@kernel.org>
 <20261215152539.1736889-3-alexandre.bury@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

I've now also tested the live GCP change on an older platform: a Jasper
Lake mini PC (display 11) with an HDMI monitor at 1920x1080 and 8 bpc.
Its firmware lights the monitor on pipe B with only the AVI infoframe
enabled. I booted with no fbdev client (drm_client_lib.active=none) and
no compositor, so that the first commit after boot was a property change
on that pipe, without DRM_MODE_ATOMIC_ALLOW_MODESET.

With the series, that commit was a fastset: it enabled GCP and SPD and
rewrote AVI on the running transcoder (infoframes enabled 0x10 to 0x31),
with no state checker mismatch, and the next property commit was a
fastset too. Without the series, the same commit fails, on
infoframes.enable, avi and spd.

That first commit also has to turn HDMI audio off: with audio on, it
raises the minimum CDCLK from 74.25 to 192 MHz, and a CDCLK change needs
a full modeset on that platform, with or without this series.
