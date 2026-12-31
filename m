Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2723606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sf4eykHC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40AE210E05A;
	Thu, 31 Dec 2026 03:59:55 +0000 (UTC)
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com
 [74.125.224.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B82CD10E137
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 03:59:48 +0000 (UTC)
Received: by mail-yx1-f44.google.com with SMTP id
 956f58d0204a3-6825f23e10bso2511527d50.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:59:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798689587; cv=none;
 d=google.com; s=arc-20260327;
 b=pO0zzFGIVCGyAw/ja18yvKR+n2OiDCM0XT9sZREC1NEOSwTujd5JSSpYM2FEKrLHQi
 b9QKDcvRtLaC6XSp1C8elIaDHh8PHXY0eS/IJhFR78cYJAc0hC4I0FJvDx8eieDox5ik
 5dE/iXgDB6HETP8Mz0C3YiusdXnfdyPSnDd2OXfQFBNIDxnM8D1PDua1nZj/8Q1Sc2N0
 zRNVsoax5CVyMEvVFYI3S2rpNNluKO3B1ENsGY+eMy1n9N/xMNkLRTW6cZnG1hBUok9Z
 nBoFRsusTVITl5AuoMA5Tnf7q4vlPUlTF3JnGP8nYlYBkx4tYpbaHJQILoytroWOhrK0
 F1Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=TXklymsvdVbYPE3/hZ7f1Lm4RFgdQsUmvoMHEDc4cPg=;
 fh=mV/kfY6rl2GVipqI1BWuck0JS73bkObGzdC4if0293o=;
 b=LloKWmuubSRjzkCRkJLsA3uUSWvrBczoXy7i/wIlfYcBzg/owGNIVlFgt0choSiT2O
 ItJm3VWgsl/hUXyAf8+1Pmu78HHsVeGUJxp3iojRS4RdlAKaQkre1QFt+xVyidoZ/Ydp
 Zjfg5mKyj5qzFonhv5C8yTQ4Q2Cn4ueP535RgF7LSjlFsSZ01chhSzPgjJhA2ppD/Ywf
 USTH0Z/hS4sikwouT8qG5rETKr35qW88sV+vhd4d7Xnvc+j/WYOl2kXF7kAOVOcP8b1C
 9ikf2/7sQeP5jBdVtq9dWZ5O0FFlfBloXxseY3YjR53Yz5fzxDh0zz8QgNsw5K+oBblZ
 RgQw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798689587; x=1799294387; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TXklymsvdVbYPE3/hZ7f1Lm4RFgdQsUmvoMHEDc4cPg=;
 b=sf4eykHC44FWgCg7ed2DOvoBJgE4n4OiYUJnFhTTl0vWiXfcGw2bVdVQprYCxT59fT
 bnf85Ur7pH5GVtD6HDDT6KKa/dKiUBCcGvIamjJggYyJdEaH4DcWLubjz9NU7nR+Phns
 Ski6w2A4/zQyZid0blnSjiYyuQOtXA+/axed5xnuXUkDXRjCJAYs0M6cGF/kvDNg1Beu
 0hhvDpR7HipugfX2QodhQ1XlEPnjPeOCiXYF+ZpXn+d34aKiCB9jmX6spl/ysflPKJ6w
 nOq09SUt0DmPt0Ya48BcwqIxN6W/0058vN4jGqw6Xd46HP+dHPfKh24t1Xftk5T7/1Ce
 qpUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798689587; x=1799294387;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TXklymsvdVbYPE3/hZ7f1Lm4RFgdQsUmvoMHEDc4cPg=;
 b=nAa4daAcbFm0n26TvcUyOLqt5N+OycvCMf3YxM5dBSRMm/0dgafunzUYnecBxObtge
 +mfhRNwpqjorVA/0F3D7Txei+YDM1y0ZVzgDQY3XZwbjVBT/MvtHqLDF7wMzhXIsSZc+
 wA96KcH4LBXcF8e4GzBxeeBpAdzfRgZxeeOGtn8yFhsOulPlQg8EXgVWGFRdOkMU/CLT
 Xt2Z/egej7NlAGYcwC9DRBhHeRmyy7d2F/PzEwYoU/EC6Yu6mQnzDfN1+R13WWbxJj/M
 M6kdJnOuyFGfMBbemEZEz6UgEuoJmAqEMCPW8t4/FqLHSR2gyBQHMfTdyyk0gyGxokYQ
 Ly4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF6BQRY1VyX0rQaaM/TT24B2Ho7tEwQU5aCPuIoTqw7Dv9oS/pi1zxDw/FU9inp/tAc3b8Kl3hVKwo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGEbRuQRmUAqJqMZvU4bUschdFip/bwyqWkn5JtnnVaEDbMGGG/
 i8cq9Pj/wb+oSJOixHTWx4Icl1hK49Z3nfW0ijtSz4l0tMSaTMtWFEGkz3pZqWhcHg4B9qvfMKX
 wxJTSjZS5sVBnsEc6AOHAupeyrswbQC0=
X-Gm-Gg: AZFdTZd/GTOJJrmsfMdIN0zyxtq1ew0nwRjyWG4c2ML+Pydkn41fE16OaqfFZUk1dCW
 /MT+bN0aSE58CqHlBhDtUP/06dTXE6pRkaOB8tta4SCHdVHO1jvKm0ZEv1R7/MWgVZegKP4NWa8
 BzPKetLk7tUFPqzOK8HJfZ3sQ5tAjpQ/oqJK639PYJ5afoB3bkHa43Z/ErWpX/QEiGkoWeRUrrK
 tTOcoBiOIEOn1YVanE2f2fZzs18Mjw1Ne3r4jyJ76iKIqDENwB24yqvu1KP5iL7sNVWaLJ61kZ5
 Cvl/i79CLrBe4z1QoqUzm3gZBMyEgB9NN7CVyu8qS/Etnpbpj7MRw36OzJd5fn1JSdy39MXXMMR
 Jmlug3TrDopyL2sI0OIDjOVDiN0bZgUg9nfSWPXqKWIayGnZ6bSNwXfwdkX8=
X-Received: by 2002:a05:690e:4144:b0:682:ab5:ff5d with SMTP id
 956f58d0204a3-6820eb77d11mr8939487d50.42.1798689587589; Wed, 30 Dec 2026
 19:59:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
 <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com>
 <DNW9GDTGF0SY.W15ZJPBALMR9@linux.spacemit.com>
In-Reply-To: <DNW9GDTGF0SY.W15ZJPBALMR9@linux.spacemit.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Thu, 31 Dec 2026 12:59:36 +0900
X-Gm-Features: Aa3M54r9vk6Vh-ngQuUpzWj35J32l3riKeSCaS8gbHmdoNFxYOJeMQpPAsxYSrk
Message-ID: <CAKbEznsWfxcOMNviAtrtGHNbXWXj0d3Yzm6bFu3EM7gViNGL9A@mail.gmail.com>
Subject: Re: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
To: Baihui Liang <liangbaihui@linux.spacemit.com>
Cc: "alessio.belle" <alessio.belle@imgtec.com>, 
 "luigi.santivetti" <luigi.santivetti@imgtec.com>, 
 "maarten.lankhorst" <maarten.lankhorst@linux.intel.com>,
 mripard <mripard@kernel.org>, 
 tzimmermann <tzimmermann@suse.de>, airlied <airlied@gmail.com>,
 simona <simona@ffwll.ch>, 
 imagination <imagination@lists.freedesktop.org>, 
 dri-devel <dri-devel@lists.freedesktop.org>, 
 linux-kernel <linux-kernel@vger.kernel.org>, 
 "troy.mitchell" <troy.mitchell@linux.spacemit.com>, 
 "Brajesh.Gupta" <Brajesh.Gupta@imgtec.com>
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

Hi Baihui,

> Agreed, and I reworked it to:
>
>         WRITE_ONCE(pvr_dev->removing, true);
>         pvr_watchdog_fini(pvr_dev);
>         drm_dev_unplug(drm_dev);
>         err = pm_runtime_suspend(drm_dev->dev);
>         if (err < 0)
>                 drm_err(drm_dev, "Failed to suspend device (%d)\n", err);
>
>         pm_runtime_disable(drm_dev->dev);
>         pvr_device_fini(pvr_dev);
>         pvr_queue_device_fini(pvr_dev);
>         pvr_context_device_fini(pvr_dev);
>         pvr_power_domains_fini(pvr_dev);
>
>         xa_destroy(&pvr_dev->job_ids);
>         xa_destroy(&pvr_dev->free_list_ids);
>         pm_runtime_enable(drm_dev->dev);
>

I've only looked at the suspend part so far.
My understanding of the planned v5 is:
1. The suspend callback is guarded by drm_dev_enter/exit().
2. pvr_remove() unplugs the device, then calls pm_runtime_suspend().

These two seem to conflict. pm_runtime_suspend() ends up calling the
pvr suspend callback, which will have the enter/exit() pair. Once the
device is unplugged, drm_dev_enter() fails and the callback returns
early, so pvr_remove() would not power off the GPU.

I think 1 is right. pvr_remove() is the side that always unplugs the
device, while the suspend callback is the side that has to check
whether it has been unplugged, so it needs enter/exit().

So 2 seems to be the one to change. I think having pvr_remove() call
pvr_power_device_off() directly, instead of going through the suspend
callback, might solve this. What do you think?

--
Thanks,
Gyeyoung
