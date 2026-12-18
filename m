Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BE7606A688
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G96tfJ51
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 753851139FC;
	Fri, 18 Dec 2026 19:16:13 +0000 (UTC)
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com
 [209.85.222.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 130C011395D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:05 +0000 (UTC)
Received: by mail-qk1-f175.google.com with SMTP id
 af79cd13be357-93a40a9a01aso125151485a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621364; cv=none;
 d=google.com; s=arc-20260327;
 b=VRfHqtIYBnXwA3xkQJ1l6xCw0O+UCjB+mfojLl+N5wRzp1Ke8VJx8SF4J49hULglzj
 CljnhcKmqRYpBDwhDSM3BWkQlV4yZeZ9WeKQOMf+pweB6st14eHG+/gWog7Hkt0zMeZG
 gPUahn0wbJmlxTSOLJuVxnEdBBn/Hnm/5F/L4TN1swGi3oaGJ3rPyLLw+zxmfQbJyY3q
 sQ0Wl1K33EVkNJMQNPjXjUr0zsU0MutM9f5NtnOxovEEuCHnLrNghqVtD2mu1sMUZdj2
 UlFuPi1Y3Pjj6qXTPFn+CSKf/8GSPfYXZP4ac8edLRKifKq6153Pi+7wimAuSAPA9hXW
 R30A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
 fh=OKQr6ZQMDWy+9br8NSKLx4mMaRYLj1be72qpcwUEQNY=;
 b=YfkzkQKWfx6W5ztPA12j4S+nA9DIp8IcVoXLbvbHfZWtOQlJCJL/QKJgFX8DbI+nle
 QpDCeddKFhn6hJHPq2w5dk+6UxiexsZcSN0VFvr/vv/Vomag5NCKn4AVGKlLlV3jcOsu
 UAmpniBz0p+V90rStmCRSE2R/15/qiykHso9ct5EXoYOoHP5IX0Vy3UtBL9Y9XsHwrRV
 66SsojQDGjACVXfk+nWIciilEsP5wy4y4ZS2a/bmRGTc2QZiotTLEOFwXZNJkFYbYZoG
 mI4/zqzT4bMe+FbmxNcSEW4SzB4NUTe/dUaIp4kC/36hob20KP7AUfUAGyl1s/3sKb+/
 fJ4Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621364; x=1798226164;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
 b=G96tfJ51LJNk8InmjW2uUbpwqxlLBx2FV9KEh++9ELDB/8k5/2V86Jrdbj6XhXh2Nw
 8Xzg+FFDxq8+jjn8jUfB2xFEPaK+mw3z6WsWBDsYdrVmfm57pwigUVo+n08Sk/L/DGPe
 16NzwIW040NpgQJcXdUOLppS8h0a7v4NSkPEZq4iAVftEEWNG9o/6se9x+UPoFQr7s86
 5wpTHZjzrSneC8C4kFIpOV9sZL155Sno71018DbU1HVGY7ibigssRASepUWcQDxAdWYi
 25G/1SGVUQrR66AI5WDuKYGemA0LS/XaJpaMm9BSKDcwXIc2GOlZ1vWOk332dDrn+DmT
 HuUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621364; x=1798226164;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
 b=tHFjaY+qqkdsymtdJpLbY7vWLhji+msou+FL4wyAgqY86ei6ilfsVw2AzzmtkHJdrT
 ItWw02ukjpljjdIIUWM6brRWbWxfM1pULyECkJpBw0m2rTKxsl+dVMZSUDWGaovmvfqS
 g4IobK7blBOx/Q9Dlzc7gQiTJ9IiK4jneOaTJiHqkA8NYusN1ZqgCQbr31T6NSOTNDQN
 bEMc3aqwG6eQpCCkSrGI/ssHtWisF/aAKD1nNA51GjFOd/HqweRePXfJHzIGKTdZjyie
 fdBO6RbGKiSJHR6m1qgLikGF5UfaOq6aqc6ce/+zNoWH6QPFyOjijZRE96x2cLJRWHEy
 tllQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHuvtptWyuDHCDdhI9/rYu0fNSVhRcifWmvDFb5GJClgbnicVHtDd7KUyina4gKvQqZjdzuk0olbf4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGavy5uSB+OnUuURZ0I898G3AjndZHr1CzX4zBiRwXba9K33B2V
 +0BnKAKBhLOrsrnZizogrpqi5QQVrzRfVkUOT7u19pGOU3ZljlvCBBM5fC3ZfWkZiJxoPJf/2px
 eNg7m/wkNx5r7sRQq/MeikrAvtsZDuNW1am1DweEQ
X-Gm-Gg: AZFdTZc0FTLurO0299B6qiVrWHrWn++2pFKg4HhsuZgZQRdeZBrVW5OemDYpiEAB2Vf
 6RA9d7K73f3OKHOHkF/YR7NRHpEErfgwxu8n4cpPrJ5cMdcNJ+/sZBFztu+XuW/nXYkm9MVFy7s
 YxRYIG7jmwlPAhCn9DyWXXt+j8Rn5DwhVZQaWFwXO8OKCjhVWHKUUo0B8vSeRk1NOVEwjTHDt6n
 vhQbzP3sd6qxuMpZmJvONqMG2skNzlYOvltK9ihs5nx/h4wjpUrogSHxJa0dMYdfFtKt9oRfOfH
 tLU/IB+3hSeLfWPwLMEMs+g1dz9cneO3mCxoWNGTRylF5e5KKMkNBBkzjPHQ3zsemQIjB61bsN8
 ytpuEaw+hhB6zGA/56fhEr2bRZZkktMfIirnIQhbQFV6hqkCQ4OvDVUj77BjCpdEzxFnEWvCAQW
 3t03AlLdN0/MmEQ1FtGtF6Gqmvsvkr+h9s
X-Received: by 2002:a05:620a:2106:b0:94c:4b62:e70 with SMTP id
 af79cd13be357-95156b97496mr146437785a.0.1797621363397; Fri, 18 Dec 2026
 11:16:03 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:02 -0800
In-Reply-To: <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:02 -0800
X-Gm-Features: Aa3M54osjmX5uOA1ibfvM29rxypjfMoVkm-acRKaqRwbOdkaZnFEhUveUDIXnd4
Message-ID: <CAC0gqY4rgMJvVAQoj81VMTzp8rVymEn8L+nTrJf5wXrqD4SoVg@mail.gmail.com>
Subject: Re: [PATCH v8 07/42] drm/color-mgmt: Expose drm_get_color_range_name
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:56 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> drm_get_color_range_name can be useful to print debugging information.
> Export it so it could be used from VKMS.

Looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
