Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FE2606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNI7Wj7E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF5AF10FBF2;
	Tue,  8 Dec 2026 15:43:56 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B79A10E079
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:21:27 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38190551625so2065045eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 00:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796458886; x=1797063686; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SplqDY2XKevG+pVMuruNvJHtV9TO7HkSW0eVHx4JW5c=;
 b=CNI7Wj7E/dggGVRAoYP/pHDOg4ht/caStPrGiYj7jlj253XFfe1TMggoj4tmNBNlKo
 h5C5DfQkSds/g/kbgS7xkFT+wasZ2tAqxHykIdow4y2c2e5fJWrPrSwEAdLrNYEU5NSl
 1Fto+RaQrKaJloplQY/gm+0Q5OqzEl8ttC5nSxtXnGS2idCnd/mXr6BTU8UwRuaTztCG
 ZTpbZ4APs8kSdf9qY7vCkRgf7CS/lOeYXV6pcHRo7HziS9n3bGfkiJsZXzO2MDTVEZUB
 6MO0btQbrFAKkjJYfKIG1DD36hSNjSVtRwvFjxt/lo/vJTG+286U62JiqP3nYVwpYpB7
 17Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796458886; x=1797063686;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SplqDY2XKevG+pVMuruNvJHtV9TO7HkSW0eVHx4JW5c=;
 b=jHDYnFjhdsMwsP+wkSFxzcj5fPSUJtjnJ1BtAF0QHZWELoeVs7D7oPS9UBdUgFWDCK
 CYiDxE/qs9piJFm9A10wfIHVx+htyPUhogpxZoMpLQYhdVD7vuVjx5/XPjln9rwkQKzf
 PCbpDQ3Kgl9AX8Yp6ahA3WpTANGxlPvT8DHcrM8Ujj7ceY7OISvG0oiCARZcuo5I2tWX
 0UWqFwsGxwgyhnH756hecLGBUmPCFmvrL0NRaYzQ74PMGEl5YFer8sjMW9FOU1d+lgaO
 Rpv36hiaZWmMQupa3eTduCYI+Y7K0SOZvnhWfdqPTvXMbGk0+WgTurB3dGcdPWN/kpLP
 xeAw==
X-Forwarded-Encrypted: i=1;
 AL+hErH7N4i7lZ+sJi5tt9LTnlW9Yny4W4PIxsJy4htcVNGXsUdpi88PUBmzxfOK7Qs+5FnSSTqrZFCwU8c=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/at8Cnsr8j5dvFh5yFt08fizyDgfibVzrkNiR08ytQkZL74Kct
 rjXjx8MHg4mQORcFI2LnfRcesK3yD6vsTOOEHwTT8FEMq44Zqul7vNe4
X-Gm-Gg: AZFdTZeu8/xKvFrEJ9ubsFU93JtOKLFk7AgU0aIgOnuKQYl8UjtggBAitVg5xJxoLiR
 Q+J6A5iakgS98bk6UbqOcpFIvidCGydCC5OSB1h8lUPWl3togzZcuARzTH3xhuoXZrENI3+HpVg
 vIhG7Z6fTHMGjLR22w9qAT0w+vR1DSHWljvjSyiB9+6f3lGicwdsGJUzrK/Co4RhAHIrpuNBvR4
 2SQq+SPVOHBUETB/xfwZmlm1h+CwY+wPb+C60roiXhZMqPAE2V9oGcXMWfPtAmOS1aM10CggOTX
 o5QtKUaoaw42jTBDO51Cv4CvsVzlzBk75Ai0vM+6dquWf/EDgj0Gye94aq75zcilgcNxsd81L8U
 ZzyPse25u8yvmNtPNDtRGmQ9xr+cDgXg62/ySF/V+DB7gRSXRDMCHMZsJsE+T7Jx35/ESWU9Mx8
 sm5Mjy6TD/fjZ3TJ0YvBAKv4NRs5SH+YpriTgveRVeazax6sb5G3zxp9FeBDrSnh/kL7q4bYmwA
 Y7WQxXyytoO+cjl3HZK6G5g+O1YJx6jDYSKxhacLbBc9ZyqJ56wIqD6ILneWo5zyGCrCDfad9o3
 BWwMdqA9F6RKIqa8k24M2u60ZEzX3mFZX6x5KoeEvhwkyYmbbpCrxUgLwsSZ+xVbuLo=
X-Received: by 2002:a05:7301:5158:b0:386:f868:8caf with SMTP id
 5a478bee46e88-3875216043dmr3654265eec.8.1796458886207; 
 Sat, 05 Dec 2026 00:21:26 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875221a4a3sm15864955eec.24.2026.12.05.00.21.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 00:21:25 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Matthew Brost <matthew.brost@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Honglei Huang <honghuan@amd.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] drm/gpusvm: reject device pages not owned by the
 caller
Date: Sat,  5 Dec 2026 00:21:23 -0800
Message-Id: <20261205082123.2597400-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251184@kernel.org>
References: <20261205064202.2527445-1-praneethb2002@gmail.com>
 <sashiko-outbox-251184@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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

On Sat, 05 Dec 2026 07:03:31 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can returning -EOPNOTSUPP here livelock Xe GPU page fault handling on
> foreign device coherent pages?

Yes. __xe_svm_handle_pagefault() retries -EOPNOTSUPP, -EFAULT and -EPERM
without a bound when devmem_only is not set, and
drm_gpusvm_range_evict() leaves a present device coherent page where it
is. So v2 returns -EINVAL for a foreign page, which ends the fault. The
userptr path returns it to the caller as before.

> Should this include:
>
>   Fixes: 99624bdff867 ("drm/gpusvm: Add support for GPU Shared Virtual Memory")

Yes, that commit already read zone_device_data as a zdd without an
owner check. Added in v2.

For the DRM SVM folks: is failing the mapping what you want here, or
should foreign device coherent pages be mapped like system memory? And
if failing is right, is -EINVAL the code you prefer?
