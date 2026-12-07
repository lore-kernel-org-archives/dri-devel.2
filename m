Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105E3606A335
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOkZSPuc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28A1710FC56;
	Tue,  8 Dec 2026 15:44:43 +0000 (UTC)
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com
 [209.85.161.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0388110E055
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 00:34:23 +0000 (UTC)
Received: by mail-oo1-f42.google.com with SMTP id
 006d021491bc7-703be215729so1123064eaf.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 16:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796603662; x=1797208462; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UZPc10RFV/jYASsK19VE2z82RtsboZVHr4mMTPhAT00=;
 b=JOkZSPuc4Ce/SROdlkAtdkXeMIbyW9+Qr9gy4HNVqvRTSyEtUhdsyKsxoRuKm833qX
 TUiaLSM3a8m6xACN9tciSl2eEi+EOe7q8wfUDVJPgeoPi07RMW0EwYp6d6Er6G2IKwke
 L6tK0xibrvCVHoyDuNJUjBwE9gDmZ9vns9XYOud/i+qP0n0zysBOvW8SxQ/HZ4Wd7zfu
 pUkwJ58LLWE5GKmlACseoj3iKqBokzDs5GUbmTkoSKewE5+WI8APR8ihDW3bqMOC4vGC
 Vy5o3CkWtnvXYdSl2raKyC513/CUyeusX7e34+lWvDQnOkZnI91uSd2B4du0caM2eFoA
 fgtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796603662; x=1797208462;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UZPc10RFV/jYASsK19VE2z82RtsboZVHr4mMTPhAT00=;
 b=PFUv+Tma8/tBvHGufflnOc06tHqhYZ7aLjTUQEsFCs5LnTk52PD2ZaKGymUnf5FLYk
 BafQH+R6QJmzGY2oixvMn42zoMVHI+GudztpRYCGCoB4YaDFqxt4KjFUfqFfZ9LZVbjg
 /fyrB8KS6A4n7LezB9EZMgUegVBaW2M/hoss7uL/TglXO0TwVN+EuZ5Cju0iFzQBFpIB
 rYprYhQARaOAYVulwZCe9X2D9YDRATfPD45i2WPjvSfPo0eKhMQb0lDldf6jGBtiMHtN
 CNAde46UkS0HyqNcYp68AcQV+FOi+9eyjjpLt2cjnyDBpEZ0UgBeAsWkkVcJuXpvyZEC
 d6Tg==
X-Forwarded-Encrypted: i=1;
 AL+hErHfOQicTHGAz9Zdw5lPUktfal1rpJZZ3ufqHQaQ5Kwi9CQVn/fUfccZirhw91mzU/2BvU/qro/bK/8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+TEYo5/ucIP7lR4KmbSiYvQQh9/02Z12jkKn3ykffN/0SlD8Up
 DNVhY1bR+++edxrltmv0ME/sFONw2W+7jYmwckKAfjPAN5BTU0IjUkBV
X-Gm-Gg: AZFdTZeaQ3Hafigz4RMZ9GgZmwv72Nr5nkqEpya3ymau3NslJizA/kkhAw5UoeFfsFJ
 lgrH7C174fwREhCQAVQK2FmsMEFf2DuAfluZ46g4tvMTzKIiGYuOYGXe3eh6Ttbpm/akXtYFx/Z
 vjnDs0PdQgoAlGbIFCiw6pJiOfEi7ObCC8OD3191uD11wUNnHDtUxPlQPryrgaQoXTFW7emUIg2
 STv4hDK/TQRgZzt/kSKvaBJ0b09fg9ObECPfgSYaRy+UQgVCNRrPiuS5EDJmgsbPbBqmZMQOj8N
 L+8zZfIO+N/WKcpfi/dBekJZVb9z+sHaSbb0uwRcdQ08mKupNsqhUBBqg0QsSK5GZ8iSf68JAId
 3yUOXUXMyuLdoZVIntZPSKtSQXelBZgwYyVxXApOenJDilBIxm4Vj1LjnPm8J2pJLWKkO/r4O0m
 YdpU7AQA5uQd7UyUZEsO/V8eX0CaA7an/7hsc7hIHrHcsPffZGmOvMcbdF6XOOLl2Faqsenn8Xy
 YOs4vtGP1xp1SpfqLidzpicJKrVtfIpBBv32zyL5iMOIV8BkxUA1OQAX/d0htvlvrzI3ZIesn+I
 JNbcMeNw3x9/6HYYnhlo
X-Received: by 2002:a05:6820:1355:b0:71a:e9eb:6b9b with SMTP id
 006d021491bc7-71bf20389cdmr6580300eaf.21.1796603662032; 
 Sun, 06 Dec 2026 16:34:22 -0800 (PST)
Received: from ise-alpha ([2620:0:e00:550a:642:1aff:fee8:511b])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f24dsm9258005a34.3.2026.12.06.16.34.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 16:34:21 -0800 (PST)
From: Zijie Zhao <zzjas98@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Benjamin Gaignard <benjamin.gaignard@linaro.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/gem-dma: Read vaddr before dropping the object
 reference
Date: Sun,  6 Dec 2026 18:34:15 -0600
Message-ID: <20261207003417.3960284-1-zzjas98@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <4f801f0d-de52-49f8-886d-1b9bcb3ddf4b@suse.de>
References: <4f801f0d-de52-49f8-886d-1b9bcb3ddf4b@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

On 03.12.26 15:03, Thomas Zimmermann wrote:=0D
> After putting the object, the vaddr is potentially dangling. How does=0D
> mmap deal with this?=0D
=0D
The address is only a proposal. do_mmap() then calls drm_gem_mmap(),=0D
which looks the object up again and holds a reference for the VMA.=0D
If the object is gone, that lookup fails and the mmap fails. If a=0D
new object took the offset, the NOMMU remap_pfn_range() rejects any=0D
vm_start that is not that buffer's address.=0D
=0D
This patch only stops the read of dma_obj->vaddr after the put.=0D
=0D
Zijie=0D
