Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41249606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PIBiOm/V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A69BB10E399;
	Mon, 21 Dec 2026 07:01:15 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46E5D10EBF4
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:01:09 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso1752200a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797836469; x=1798441269; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C3imibtlKov0PQvp7bOIik3Lc9V7yXAZmq/aQ9SNbwE=;
 b=PIBiOm/VF4lxZh2CwJPRbk3J4WxictYSi7qzLYDh4LywlO6ktpZyChI3AvToXHIRYP
 0fXNKAIVmsDXdXXVPL3hROdbcqJ0C6zhiHfT9+O7ePS2emqKlAwIiJ9mM3WNXqIQTvRE
 rCqkjuWh0LupZdk8aXRj5MX9AAppKIaz2BU0X7JQP8qRk5ELxpJwGQuXcDRJq+xwe3oa
 7KECQBLr4LOYcXegnMqnYbphBrqcrEnJqKeTcw+Q3VTvEUA4ZTWYKLJfXzvbX3eJwz4H
 /prgtPLZ8/Soe8CzYSmy3FzzHa6i8tsqCI+4SeDk5E9Vs1iZjLCpp+Xp8SJFreI40CqH
 g05w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797836469; x=1798441269;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C3imibtlKov0PQvp7bOIik3Lc9V7yXAZmq/aQ9SNbwE=;
 b=zdbRU8lR5zp/VrTv1GjCuAMmgey8TZLOE1v1mercEWtneL1L9yYsa747pYRQdDoy2y
 9TaXMOY+1rVT4vcVLme/+Op3ZqS4noIqSWPFWq0CH/lbwi3nzv2lBQUl8dERH6yXY4DH
 mx8DhIqB635k3rdpnAF7MS5gGxxlPh0M/XvVtOcjFzRkvw/bK2ANUsk7Ae2P6j9n7HBO
 FgjdKKtxF5fEWiKa75ebR0jH7AnGLn2ks1CiBNztv27i06XJ96krWGZ4Eq7PHZ1ST1AF
 uYwyAtKEObEYj8NPVWrEZ3kE2wJ8sI5bYsrHbA8EsjhWyGYvNuHgVPGT4KwfhPhgGBQW
 nH1w==
X-Forwarded-Encrypted: i=1;
 AL+hErEO/rUuZ7xk2YP4T2eYH7PFVlU4DdBt/Bu0EMub+GDHRLiIBzD6fN5jxjBsksoxd8Nly/KiwihTo30=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8OnOpg6wpL+GRcydTOrYsdUYOVuylVW+2erljf7plLs+gkKzO
 Qhz+ITzUS7Pd593tpRT/9FCmuKZtDNh4Rz4dMLs+1Y+S66FTvqDkIRpdjWqVZH1Q1KM=
X-Gm-Gg: AZFdTZfj+3JM8DPxogNeCtrSIG1PnVWLdGqfqulYK8Vjr9XBipEKoB9smD2KWJD5NsP
 /2i0lFrUxM/i/GriKkN8bwt7XiZCDuvEH4k2ik3ZdeLLRJjippBXH66CAqOcAiHeUNmLGvVczY8
 XYX8N9kOsHDPmtNvdDOk8nyxHzlt+IionsMjzWxN/MDswS+ILWhgtPJC6LtAiQwxL3i1FXaq0YL
 gfzcIx5DebBeHttJw3IFAH4GRubXd0V+sCxHdE3fqPoD6w0QKQj18uMjHdzo5r27nXqd5fHoIMl
 s22DLhlvZWxkE9XUmzWlmJZzCKmCmlaAURFh3vnUBISKcaoZrkzK+Gwb3NM0CBAonqf+63c9eu7
 ZZvW3mLvUGeMC1i5kf3buIznecuiJ5eW+ajPaJH3+hzxSDzu6iwld9N/KasRYnu9KsyA8xr1Jwy
 f7aI5h83+tlaxMxuS+EVeMg54cMMwzL68X7/YLOZCKOnENVtjJUWv9gZVtjXIik+G8uCfv5RxFb
 yOnAmJqgSgROCVpOZ7pdN4CL5xmtI/HYAb7ezfO3cKfHjg1mMV2kflOXVvFHzeiUFIT3qrgbotR
 Ui7drCJlfaFucS57AXOTnE5zfVm7yKP2hmHpG/q0O7Iemi+q8CqnfXckodToXJHhoCOYbfs16oc
 NRAQoTGjO
X-Received: by 2002:a17:90b:1d51:b0:3b9:4813:a6ef with SMTP id
 98e67ed59e1d1-3b9b388ebd7mr4848279a91.6.1797836468718; 
 Sun, 20 Dec 2026 23:01:08 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9afd23eb2sm9752185a91.1.2026.12.20.23.01.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 23:01:08 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com,
	sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v7 1/2] drm/edid: prefer the highest vrefresh native mode
 for adaptive sync panels
Date: Mon, 21 Dec 2026 15:01:00 +0800
Message-Id: <20261221070100.2167026-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281040@kernel.org>
References: <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281040@kernel.org>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sashiko,

Thanks for the review of v6 1/2. All three findings are valid, fixed as
below:

1. [Critical] uninitialized cur_mode in edid_fixup_preferred_max_vrefresh():
   Fixed. cur_mode is now initialized to first before the first
   list_for_each_entry_from() loop.

2. [Medium] missing cur_mode reset before the second loop:
   Fixed. cur_mode is reset to first before the second
   list_for_each_entry_from() loop, so modes between first and
   preferred_mode are scanned again and a higher refresh rate
   non-preferred mode listed before a lower refresh rate preferred mode
   can be promoted.

3. [Low] _drm_edid_connector_add_modes() scans pre-existing probed_modes:
   Fixed. connector->probed_modes.prev is snapshotted before
   add_detailed_modes(), and the base EDID fixup pass now starts from the
   first mode added by add_detailed_modes() (with the same
   base_last_mode->next != &connector->probed_modes empty check as the
   DisplayID pass), so pre-existing modes from an earlier probe are never
   scanned or promoted.

Updated patches follow.

Best regards,
Jianeng Ceng
