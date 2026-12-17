Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3E1606A68D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1jpb+I3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4225E112E13;
	Thu, 17 Dec 2026 08:41:01 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E6D6112E13
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:40:55 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso4206955e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797496854; x=1798101654; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
 b=M1jpb+I3Wnno3jnoP8gLvxgy058Oh8P8lFgSk75LvyNdu2/25YDNL+zX9UCONOO3Ce
 ZEQcWBdc6kFpoxG6avxc+4HPmkWzUShhFQexzICBY3+n1d++eg7KB8LB5MXK1trSMROX
 +qCrLqe64wMG08Y0unGayEP8Kkyiac9/xlToB8Hcdcbx37ccW0GAPxPBzrK1Gq/OCZ/u
 DyUB9WZAGqhk4kdQNSc+V+edz3p+FwvTU2cgQD+L3u7wsGx6xSHS/zI/ylTWqx9V9QSo
 kp+4bVPKw6D3kEtdUGo+gwFIRb2AqtouzZbznue5pn2CfPdMmnmXLY6mHbWaSexbW1tJ
 LWkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797496854; x=1798101654;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
 b=GxAn0ZUB/ewzQ6Ir1PFfchJt2iPMVXkyTZU7HoZ6y0OFOJsQtMls2nKnbqiicQ03yg
 O7Q3YUfOQSdWGnaGDKDLXxg272H8/BjheY40vhdlvVEltcdiFy8PrvK2w8vVtDbfgtQX
 b45pk/nV5G8i1ExIb1EfrgYHX4Wjl9tQOKuZWiA0+5YPSR6XyLLL/PVvqDitBD3LakB7
 FZIPbyhlPjxiqu4tb9tEI05DgtIjJr/A9kWNGbAjx0TRFdl2LgEWT15REfTW2GIIBDOz
 TP1Gs57a5d14ik3+hYg5jMRHjG8hIt+9WZmo+3vcu4Mz26Yf4EQws7dVOBzdF9Yvl1Nl
 5HRg==
X-Forwarded-Encrypted: i=1;
 AL+hErHQRldCPp8AAhsvq/c/bWsdKMOLiXcj+nG6g4FCno/DvdMj8aK3XYZYU2k43F52XNTFQ+WwJNcv0Js=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE+BTxR89UeFOuYr1aP0Dn87PBWoXdc5Aj8BkCJdT1+h0AUz2xJ
 MPRvxO8dnwXkV0bSDiwmdOf4i+1gSRDb/8XmymtIDiSvTQ0MCcudEs8l
X-Gm-Gg: AZFdTZde8d/GLEYs3DLjSBQ/MqVJkdq5I1V/F9+aFdRix02k7BYly4UfBEzA0R30QYB
 65TV6e34Z9WZDgJjC894gUgqSTJmYBPUVcSIy1uWXZ6yHu5l46WvNpM44bSA0SguYNv5fVsAiFh
 TTBHtOwcjqpz2rz69WcrdMCRnvXPLAY7InsHuekgEwo02IJ4TS1Ik78jk1ENXIYUw0+iqKm4eAE
 xStOF8d0KFhF4LGUAE3iWNBiuIXCkJc9UcadEXIFxvXj17rS/pIXc2T4shFY4MDly6y6MM2dcLa
 lXyy9JOoRUiVeyJdTm8Q4e/pXkhf/rffOsA9IhteblTP6OA8AoDoZ7sYFOn2Koh5NbWns54sTkn
 6eIFUE15Eem4nmnGGa8Y+Eju/dm3tdTK6Tk23MQlzkZdaPzoNxUhfovvqC2rn+AaogyYe4JT2dc
 MVTuz3jHKch01vS6eWZs5py93WGFIrTaj/F0GNWZeqwDxrrcFZU04G5X8WUfVR0d4N2brYD0khH
 LWF1ko2JmdQ83rLC8EnXrH8+WcJYx9Kj9krjUuzN8pwFWJ892fpAGXPJQd7dhcqk7wrhI8is+oW
 dAB8kQCrt2jqB0fjDjTVMIkJBuRu8VXflISlYyn5Rw46rwaO+nPETEG/Sdpq0cUdFvN3zXaZGLE
 CKA==
X-Received: by 2002:a05:600c:a301:b0:4bd:8fa0:17f3 with SMTP id
 5b1f17b1804b1-4bd9902323cmr49563015e9.17.1797496853754; 
 Thu, 17 Dec 2026 00:40:53 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e6f9bsm10535460f8f.54.2026.12.17.00.40.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 00:40:53 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Ard Biesheuvel <ardb@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Helge Deller <deller@gmx.de>,
 Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Jocelyn Falempe <jfalempe@redhat.com>, Sam Ravnborg <sam@ravnborg.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, dri-devel@lists.freedesktop.org,
 linux-efi@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-embedded@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 4/6] drm: client: add splash client
Date: Thu, 17 Dec 2026 09:40:51 +0100
Message-Id: <20261217084051.4035658-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261116002156.1027726-5-maximpedraza@gmail.com>
References: <20261116002156.1027726-1-maximpedraza@gmail.com>
 <20261116002156.1027726-5-maximpedraza@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Hi Thomas,

before you pick this series up: I found a bug in this patch, and I am
about to send a v8 that fixes it.

If the device is unbound while the firmware request for the BMP is
still pending, drm_splash_client_unregister() waits for fw_done. When
the request fails, the callback queues the work before it completes
fw_done, and the work can run before the second cancel_work_sync().
It then commits the modeset to a device that drm_dev_unplug() is
already tearing down. On virtio-gpu, whose virtqueues are released by
then, a GEM object is left behind and drm_mm_takedown() warns:

  Memory manager not clean during takedown.
  WARNING: drivers/gpu/drm/drm_mm.c:965 at drm_mm_takedown+0x48/0x5c

The fix is small: unregister sets a flag under splash->lock before it
cancels the work, and the work returns early once the flag is set.

v8 also carries the fix for the issue sashiko reported on this patch:
a probe that finds no connectors (an MST hub going away, for example)
leaves the modesets as they were, and the splash set the old mode up
again on a connector that may be gone. The modesets are now switched
off before every probe.

v8 should be out in the next few days, once both fixes have been
through the full test run.

Best regards,
Màxim
