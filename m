Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143D9606A32F
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qI2W9bsN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 745B310ED64;
	Sun, 20 Dec 2026 23:14:14 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6902910ED60
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:54 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so28386095e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808433; x=1798413233; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=;
 b=qI2W9bsN0N+RVdreosGEJz/xRnWnoAtmeCUIvIDpGsCC3sTCel6gbl+hYyDBtMEuaI
 b5i9hvzzE+f4JtLm0EEekLup6SyiRy7qUHN0J0wW50O6ae8t9HFZE0HYdTU0kRC72Eky
 l0bS9Riy6DpOLa/EwIIYUT3dAFk0C0Sat8eLNWUHWx+TItiX5fAReKufw1KLFK7vazfb
 tPc7OCRWS51b2/bXpk3U+6LiFjDpjZ9O/Kr6JadfUQPdDWeLmAIotvCjhZeSALT8TvHf
 ToRd5bZI+lxuGG0TkL9aDBINKwfEjHNB0sgj/pVD9YSkdKjmJ9M7Zo0e2Ze0nwce0jr0
 clcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808433; x=1798413233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=;
 b=ip25zQ0DJ9bmjB372hUju++8o281QW8iIZ0XJDc5scKDfHJ5yzXoUeypSYjezJPWCx
 2Nu9dKYvrXMFpY/VeDJz8lzRtrAr69zJmKFW9FQw/Lgd7sqVS62xxZD0uUioYyZ+uxSO
 Z1P17I0hkBXSRV5wOjOluIBEnm6lgftEzYwEEhGMU2WNt9WqYqwIkk87hHi9nzDpdRyb
 Al380j/473s8UHYlBmF9HjuH9nWJJ6DA9qWBHAoDhclc4iH5UYRSuW5Oa2YhoScDI6ls
 58+Rl7ssiZrab4rfSs5NZfFtOMuAprCVn5copD+TfCitHYl9a7VVj58BTVjCEXmL7s6b
 /i/g==
X-Forwarded-Encrypted: i=1;
 AL+hErH+AEs4QzdEfFL7pGFF//dycEyoK4lc5NQhkzU3CcamZO9CiGvKClJdUjP0B6XpnDszudOYlTbBmKI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFPFuYNROamem9Dah9VeZDUH6X9xXY8seHZbBmnMonUQ7msSDfS
 Px8Vi0TukgNAYYRE/5UEaonNBvVInY5PuwjBKg4yIA5VYOEi3Ow7R6Qm
X-Gm-Gg: AZFdTZds4Klf0nSwt/IxUK6cxLT+IdAjiCxaWx+z0M0roiAonExkvTiq2rqPBg/YQEC
 I7/D0vBv7fNhGxnmYeecmpzBkb9Wx7tqVTqHy1tHcCCi7LfgdOzbgPl9OOZ9/ACsCOFK4P87ku1
 worSZB+GjAp4n1aGGqjH4TPb16AzPjX2Hmm/Dr1gpif3zT3WuJGz270bktPx2PxpeHH1dle7Iq7
 PMsYYNG7ktAIcz8F/w0/8oTb4j0mmrp1YtUCGDAS+rh+FJB6/xzHHZpTi8XK63eHKHvZPmibgrq
 r6bho/Va4DTJDibUXl0R9UzooP1qHcWVHf+ldRc55pVCw6vD96/Ux7rFF1MbGg9HXTRnKUxMZ1b
 zRLpW60e+K7JywBRgj06HRoFrrbB0p84qqXlLWTyazlPoQeUv23QFSsh05nj9xhLj1sXbaMIMut
 uuOukASHv9HlSOeaXFpkzivx/v6fiiOy/MCIQsDpcY8NVJG3NEmbwYc2Gi5sIGiUAR/GbYCSs0h
 4+hxgZPiy26B9sLzOjFdICzb8qUU22LeODtQbOm/8OyDiyg60+BwkQ7mDGA561jaYz+6fw4Zxkj
 BhxQKkguX2OyLe4tod2MSNEhJiCbBCaEdvRfgAGc15zQReku2XT0w3EBfw/Y9OoiKxnpdO51MxQ
 OE97wQ+YmIRDKN8OHRGel60Sn
X-Received: by 2002:a05:600c:310d:b0:4bd:8168:edab with SMTP id
 5b1f17b1804b1-4bdb28a93b2mr90738255e9.6.1797808432781; 
 Sun, 20 Dec 2026 15:13:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19de66esm12655377f8f.39.2026.12.20.15.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:52 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>, Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Joerg Roedel <joro@8bytes.org>, Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page
 tables below 4 GiB
Date: Mon, 21 Dec 2026 00:13:51 +0100
Message-Id: <20261220231351.41262-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <fd4e087a-982e-414f-89b0-96505ca2878a@rock-chips.com>
References: 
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jonas, Chaoyi,

thanks for checking -- agreed, and v9 (sent with this series) does exactly that:

- 04/13 gives the NPU MMU a new compatible, rockchip,rk3568-npu-iommu
  (added to the rockchip,iommu binding).  rockchip,rk3568-iommu is left
  untouched and stays on the plain v2 ops, so RK3576/RK3588 fallback
  compatibles and the VOP/VPU MMUs are unaffected (matches your Fluster
  results on 8 GiB).
- 13/13 maps only rockchip,rk3568-npu-iommu to the constrained ops
  (GFP_DMA32 page tables + 32-bit DMA mask); rockchip,rk3568-iommu /
  rk3576-iommu / rk3588-iommu are listed explicitly on the plain v2 ops.

The ISP MMU has the same v1.0 limitation and can use the new compatible
when its DT node gets added.

Kind regards,
Midgy
