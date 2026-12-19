Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043A4606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 08:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdNjAqgf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69F1610E0AB;
	Sat, 19 Dec 2026 08:02:32 +0000 (UTC)
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com
 [74.125.224.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8103110E0AB
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 08:02:26 +0000 (UTC)
Received: by mail-yx1-f46.google.com with SMTP id
 956f58d0204a3-68025ff7ea2so2161997d50.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:02:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797667345; cv=none;
 d=google.com; s=arc-20260327;
 b=Bzo1w/5N702JRs8W6zusK4XsaaGgb+dnPEXLi8OUR26nIzdk4qbIl2P4Q4479AtBeV
 L8rpMHw5nlP4LSkkCJYy3OmffV4e8yxTPBy04FWn6nztb0Sy5x4bjvan6lAVPiAK2pI+
 5AMyGqyTvhAYk9U7eGE2ROI5dD4rD1eO8+/sFV4zyYX1GwNjkmAQ7fTt1+NJ0I/fKP0c
 V5F3bjpwy3mILhbs2daRRoa9sRODjORd4fXGUXYs/eRk7nYgG1x+PMka9zhBugoiAXX3
 r0aYDV/rnTk2gJxVOje4DK+tlR0GzqMq6omIlT4llvtqcA8relk6Ot19V7TWm5JsKpbu
 yqgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
 fh=xfU/Y6D9h2pLrQS1mx5UxG/VPTsFvswH4MWGtVElAck=;
 b=bDZjxYiC+ZB0fWV+2fikXn2TKcfzdAxzgpyGcoiHMhMhP381p9d2km/aNucyajvFIE
 1t7MxcYMlWpPv4mANz9wfhmA2pLxwNPxCzyUd/pryoh2fcO/r+aYrhMqS1BFQipRpvqt
 qjxEW9okCp6rw6sjKiecyBsXnAIkT4P6CNR2spZMyIluQQhtD0t3f4DdD0YuV906df63
 nVqAc/vilwkJV+cgcTZ4fQXCYd4+QlFyInDL48dh4S+4wFawx+OEMV1UFUyQIemKPmTk
 qtajDaH237L4ojGU/qBi9k5A8/3JFYFDUREyjLO2vI5SnCsMbttY8sj7IGxm4ElqTgqz
 Irbg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797667345; x=1798272145; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
 b=cdNjAqgfXBi8qS0SezEnEWEnzkhYCE13xYJfKNGGe+4HftAe27E1RjUJvb2jgMloPF
 EXR2yWLxcEACYhnziFQOOI0hFXAgphfUtxD1a/7Yb5+uPN/jb7rNMOfFpEESF5KXytb6
 Mk5cd8niV200jKVw7Yh/O7TFSB7XzaWf6rZn2yQx7gNIaC+qQfbSoNrdUmMg7uQIlc7E
 HWUxW9Zy2WxVCfTQxKpvnOYpdbJqqAedgmGDGL9uvqHBgV/9Fa41Gl0BO/APqFeZVx6b
 aaxYmoURm9uFRMrDDsewEcGeOuurfxh1Su7JtI12OZwSEnwSKJsjlqkz2Jm0TRv3pzAA
 ObFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797667345; x=1798272145;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
 b=KQOaPywnLw4lO9QAkmMLdzWwI7CL70ko5+hGVnkte8y35QjujtJYs9fDiZginaSLNv
 S+V3o2OIsnNydAUtYq32VccgGxVjUhZTvf3TUS2dplNuNS4YYSZjCoAVdg0XRTubVLH0
 xGjJHv5ykqNG04vOuY6E9tPJAYy5dQ8z0pWDlL9KDSV1LmsJ0yfGmpPyy6f9O58gNLjo
 0TF9jcYMa6FVAadD5d8Ve8XXn0eiTXtM6aTb43qaSROKJofAfkH4K1ilW+gWCfGdyWWd
 bakwP3/WdH5YHAA1T3BbsU5n1mVnXNIheDemHx56CbUB6hC9Cwb95kIAkYohzIq3bPbk
 lJgA==
X-Forwarded-Encrypted: i=1;
 AL+hErF7lH/hgxVIZWC3neEmuQFqPV7zsFONu9Eib0GyT+0uUEHsdXoC9eAJS1ozHNVRbkQxC8xxPrpig2w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEz6Mk+S5aclUb/ruSbZzeXuzW8MZ693VF7dzueTUKhcqtghXF7
 0Wm1cOTU+GBt4PmpUa8RGLen3WOT0mdyoAXDhs1KMRatfvL5beaugB3rZSmsn5glrfVS2ugeJr+
 5zD6/I9RVoUH8iJH3qbgDTmR9w44AH5k=
X-Gm-Gg: AZFdTZc49h9XFaLUqsrbkf30StVOkm8oU+xPCPYjc9xWA7FGXWd1a1LZz4oTdZjLS9G
 CkpgFCyOXudGNncOmY56uGaP3/XczFnszX5I5Z3pFls/63IxkV5C8LoiPSGpZ/PetT2dJ72Feej
 P3Y0c2yBW9DzBRiU8mhonp64CYnrE8t4TpfhMCiwec1AoFJzhoGstp+TPPQpTtGO0C1FylMDBdK
 JTeyvNZGME7xlZ/Vzntll6D53m25Xk0CWcK0gbmOzqopuZE0aiH+MtQRCLoF5XFdvLfuYUCo88X
 aoAxcZE58NeRnqt3hjvUaz076uhou02AjmNqXAgbA6H436GCDjz4+zYZN5w/F8KvAEZurJXWCbS
 DfCSOix+KJc1zWwXw1teesCEwa1tPc9D3sizZ1XFTpTnqnTAgPbAU+C57W5RHfSgEFvOwpgEvuI
 wK6ub1Fsg=
X-Received: by 2002:a05:690e:23d1:b0:680:ab94:103e with SMTP id
 956f58d0204a3-681d9e81fb1mr219643d50.25.1797667345244; Sat, 19 Dec 2026
 00:02:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
 <20261219-pvr-vm-bind-v3-prep-v1-4-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-4-fc2a400f9e83@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 17:02:12 +0900
X-Gm-Features: Aa3M54pCgRimdw28gK2ly23-nVvNzZRwOJwepuIKZ1nwJ1ELMQTrmuQ9O_JpbnA
Message-ID: <CAKbEznubEXDKxWGcF-NrtMT0wBJk1soC1fjz-ZdwLeHVv=_Gfg@mail.gmail.com>
Subject: Re: [PATCH 4/7] drm/imagination: Fix UAF of removed VAs before the
 MMU flush
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
 Jiwoo Kim <arpe1618@gmail.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

> The unmap and remap callbacks unlink the removed VA right away. The
> problem is when that VA holds the last reference to its vm_bo: the vm_bo
> and the GEM pages can be freed as soon as it is unlinked. But the
> callbacks run before the MMU flush, so the GPU TLB still holds
> translations to those pages. The GPU can therefore reach the freed pages
> (use-after-free). Defer the unlink to fini(), the release stage after
> the flush: collect the VAs on a per-op list in the callbacks and unlink
> them all in fini().
>
> Also fix a missing flush for maps that overwrite existing mappings. A
> map can also need an immediate flush: when it overlaps existing
> mappings, the overlapped parts are removed. However, the flush
> condition only checked for unmaps, so the flush of such a map was
> deferred until the next job submission. In the meantime, the GPU could
> hit a use-after-free. Flush such maps immediately as well.

Sorry, I missed polishing the commit message of this patch.
The message I intended is as follows:

The unmap and remap callbacks unlink removed VAs right away, before the
MMU flush. This unlink can cause a chain of frees:

  unlink
    -> if it drops the last reference to the vm_bo, the vm_bo is freed
      -> if the vm_bo held the last reference to the GEM, the GEM is
         freed

As this happens before the flush, the GPU can still access the freed GEM.
So, defer the unlink to fini(), after the flush.

However, maps defer their flush, so a map that removes VAs by
overlapping existing mappings reaches fini() without a flush. Therefore,
flush an op that removed VAs right away, even if it is a map.

-- 
Thanks,
Gyeyoung
