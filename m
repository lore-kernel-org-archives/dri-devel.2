Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F7E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=Ylo3cvec
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3836010F560;
	Mon, 21 Dec 2026 11:01:15 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B44A610F560
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:01:08 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so5141935c88.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1797850868; x=1798455668; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
 b=Ylo3cveceTi6glTUmBNHWwF+vCCGrGn8Jd6NmH/byT86UhPH4uF4e/ujK1KwZqGqVO
 fiTkOHfTLuVBczIDO4a4ZICN+d4XEwUTP7XzqBf+2YDTcXsYfXjIL0Q4FHmiEb7+Woxd
 urclwF6JKRhGXjUwJLT+uaB+m7DGv1Ho7yPEY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797850868; x=1798455668;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
 b=x28ZN/t50L17bs8qIkEDuPrkeR4ln47HmEZYXqdPNISdIMDZThoi9Z9e8JPBbM1url
 AkVcFbExqmn6zjVSJx1YkHsjfsBK7Q886yJMwbQXvoOAFhKJv0gXfAZAuYO1fRPSmf9f
 lBVqZtkqdnSB3gdwkzSrtVo65Z5Hcd+jfnf4I8uqLqR/xOO2TPdtCpVxpGOAE+NutLEB
 Q4Y6rWW6t8HWoeWACfheALLWk/OawL0YxC6/uH/ZY/HdTuO0fHGhi1obYYI1FIMC6jvo
 pIDJnNFr+3ePVkbC9Q9lWJ0DQYPskC0wrRQmPFqRDHjBgfCCbDOUsb06xyu4PreiDUHy
 a71Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFPmG0mS4ZKmV0lfwiEkfj6NRFl8WgsUQC1IXhbqsYeIVKef43FLcoixz6KAkgOT14YLX3RjWkuOfQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHcbufMlMq61hPS0lUKImKP9zDq3F8NWh4s9V9Co2ZjPBLMKm4+
 YYXVolHjJT/+T5HSIBAdxcdv6WiHPjNZoDuiP+m1KSdTj5XAf1gVOFf4L8E6+/y/CdE=
X-Gm-Gg: AZFdTZc0PDGYMp5n6kH+kHpISFyFttzVMVQz3FuB7HDm9bRsBAd1fsI91kWaqrjXAvg
 76zeWCp23xETY40pWNFk9Loz22jaXbX7zNih67ps+VJ6xTZnHnXlicp6WMkKQNKVA7yQiDyP26C
 U7lQhKmEjIuaKuxNxbz4LKDO5VG/EirqhD6XUINfxZ0UFIE4S5+J4JuMqNr6MEGEgRevPS284Sl
 tnTjNusiVirlvL21Kx9hNzbRM34fcdGgTYoBg0HdkzyvgA5PhFIhFJXjRilW+YEgW0XWFuYlGov
 KWOSQTeRx7it+5canXhVEdSoOcPoeI8umKVor0TPe1qCmwxIxSjC5lFludRksbjNvMTjmfX6Fqd
 48ZWVEGSQDuzQhYQ0Vu/2MElQJqCgIXVOJdHr0Hcuj7aaj+SHKYnT+4AnUKJPfSszQAu/Gmm31J
 HwPSm8sUM4P7jLUFZGDnuF7u0C8u/fOJNs1G0AZCF9X6MO016jQFGKsdiKewSQ3vSIODSAgHfOw
 a7qVGPa6vN5xaiAGBaLkAJXNDAAjmIDrCfck17c6oZkouL0IazfEj7m/Cy4UDkdk0tJt4x+kEt8
 Pb7SOYj1EPx4XQcLnzoD6SgHQzKHH5LTckbV11H1Ueg6HjDi3sf3NOwK3cfiC7KuNUQU8l0j0Bb
 u8HQsJEw1NrqZwosbVq2Yj4BZ7TJoG3KNzg==
X-Received: by 2002:a05:701a:8155:20b0:1bf:6d99:e6f7 with SMTP id
 a92af1059eb24-1c14ecb6114mr6581355c88.9.1797850867842; 
 Mon, 21 Dec 2026 03:01:07 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c49572fea9sm12909219c88.4.2026.12.21.03.01.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:01:07 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Midgy BALON <midgy971@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Weihong Guan <weihong.guan@gmail.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v9 00/13] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 20:00:33 +0900
Message-ID: <20261221110033.22844-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Midgy,

I tested the accel/rocket patches (05-12) on a ROCK 5B+ (RK3588), built
as a module for a 7.2 kernel and compared with the v7.4-rc4 driver built
the same way. Two problems showed up.

09/13: rocket_core_detach_vm() leaks a runtime PM reference.

	pm_held = pm_runtime_get_sync(core->dev) == 0;

pm_runtime_get_sync() returns 1 when the device is already active, and
it has taken a reference then too, so the put is skipped. After one
inference and close() the usage count stays at 1 on each core that had
the VM attached and those cores never suspend again; every further run
adds one. With pm_runtime_resume_and_get() in that line the count goes
back to 0 and the cores suspend.

11/13: the error path of rocket_ioctl_create_bo() oopses.

	err:
		rocket_vm_put(rkt_obj->vm);
		rkt_obj->vm = NULL;
		drm_gem_object_put(gem_obj);

drm_gem_object_put() now ends in rocket_gem_bo_free(), which
dereferences bo->vm and undoes a mapping that was never made. I hit it
through the -EAGAIN of 08/13, with a reset pending:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  pc : rocket_gem_bo_free+0x3c/0x140 [rocket]
  Call trace:
   rocket_gem_bo_free+0x3c/0x140 [rocket] (P)
   drm_gem_object_free+0x24/0x40
   rocket_ioctl_create_bo+0x2ec/0x398 [rocket]
   drm_ioctl_kernel+0xc8/0x138

The task dies with reset_lock held, so every later create_bo, BO free
and reset blocks until a reboot.

11/13 also does not apply as posted: the rocket_device.c hunk header
says "@@ -28,7 +29,7 @@" but the hunk adds two lines ("corrupt patch at
line 29").

The rest worked here. Recovery from 93 forced job timeouts is clean, the
iommu.c:157 WARNING that the v7.4-rc4 driver gives from rocket_reset()
when clients are killed in the middle of a job is gone, and 12/13
returns -EINVAL/-EFAULT for invalid jobs where v7.4-rc4 returns 0.

Thanks,
Sidong
