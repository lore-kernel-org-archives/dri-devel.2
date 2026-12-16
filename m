Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB519606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:41 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 027C1112D6A;
	Thu, 17 Dec 2026 08:04:30 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F1C1112A2A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:47:31 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so1819687f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:47:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436049; x=1798040849;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=;
 b=efd0hwE2ZqzqhdtWiG4r6J5ZhzpRtDTkI8FAxwpVvtHOfTP2O22dqvnsHXqEb9w7o8
 dtWOIuqetXFsTI5T+C53AjpngxBwztRF/6l9ezOxKcUx55rcOzXp5bB7is+2Qd8ha60L
 aEb0Q1GOgKmwH0NSeKmbQdc1yBz9JEe20RS/jk+mkEHe5oMexUmI6nUPmnG7ceUnhOdO
 j8keTaesPMndjrtBoCSksJGV8N/umGcmE8JBVaJOZBfzPz0X9b53w0QLRt8c7iHySZif
 0xNn4LxFJUBw0DU4jz9zyvRJzzf/gZ9wgDTPw6JNWdT5Ty0I5DzboHPvu6Ly0IuZXMCK
 kLDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFyzmU1aKRblyScS7J2yw5/4Ol117L+vsoPaiBwFLL4+fW91CXyKSAtKSGlk5etUSWISMYLJ8aaAgc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEZOQKX/GNRQ+xwLqnIw5J82z4QjKzRQtokPfYG8+22paYSeNmV
 d03WCv5p9HoEPaPSIyBTItrXN62Mhk/EizpcZ4mF1MAXPpXOE64Gqj+I
X-Gm-Gg: AZFdTZfDbABxk/056TFTyEh1wI6Xopscf/coGYgsa2mcIJqKXx+OitQa3VedO0+37Zp
 IU5pDtoQtR+vxq7F+mkSlHWKTWjd1AiiMT+Xu0d7N2KYoeBQU1DuPjz5MLPGr62YbUIHU03OeZ9
 V3UR8RnBld5f6MA/Hpt7cQIZOX+vpvYE50dATJWcgGSDfwEw/wf5bkaKCOW/ROI1ZQSSwjkDzTR
 u9T7W8+UbJi67yOwE9QBNVLj+GOHt868AGWK2/yHuRDSXmOTHAGwuqV6YFAjRBvbs9Jtzke/6pn
 3zZ2eHs7mxh8+ZU2r7A8a5ddsKNOJtAoBi2dhuRZIJz64JCBJP4HBodmrvA9vdmQmEV+3Pvt7GD
 fNcL7W2QyfUEkrHYr7uFo4pkR17v4s3/xcbwNUVZba20eKkTJbN9vgvBpnJOMRRSNxrsVCjj6tk
 7rX+2AGgGbOh3a4clw23V/xYEbWMi6c5bHStCYGU7/S9u0rOOktGaYxt6D2ij9tPlXJTSg8AKLg
 q81BqvFwwv6JHIK5QlW27jtzL4i2XhMkNjalImpERvfKXuwazXKTYF+WlIURpB3A/eh+vjrmHWF
 l0PKGWAQ/U/cc9T/pCuCW7cjg0wbIRKojDyMUpvzAk/mOzWNVcp9q2DMVA7YnrOaUXIT0kY8WR+
 1c8crW50EY4w0ugP7SbjyvFHYGiiNsOawoiU0gUFf3zu+g5KVB9nHroLF2Tf7bgVNuLQ=
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id
 ffacd0b85a97d-4ea5bc73449mr6258038f8f.11.1797436049390; 
 Wed, 16 Dec 2026 07:47:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327ac1sm6830402f8f.36.2026.12.16.07.47.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:47:28 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jian Hu <jian.hu@amlogic.com>, Chuan Liu <chuan.liu@amlogic.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate
 and determine_rate support
Date: Wed, 16 Dec 2026 15:47:27 +0000
Message-ID: <20261216154727.1485022-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 12/12/26 21:45, Ronald Claveau wrote:
> Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
> `determine_rate()` and `set_rate()` callbacks to allow changing the
> divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
> under the `CLK_MESON` namespace.

The T7 needs the same ops for its HDMI video PLL divider, which has the
same val, preset and sel fields as on GXBB. I wrote a similar patch for
my T7 display RFC [1]. I will drop mine and use yours.

Two comments from my version:
- recalc_rate() rounds up (DIV_ROUND_UP_ULL), but determine_rate() and
  meson_vid_pll_div_get_div() round to the closest. As sashiko noted,
  the two can differ by 1 Hz, and then set_rate() finds no exact match
  and returns -EINVAL. Using the same rounding as recalc_rate() in all
  three callbacks avoids it. Mine did that.
- In this version g12a_vid_pll_div still uses meson_vid_pll_div_ro_ops
  (sashiko pointed at it on 13/18). I have a VIM3 (G12B) and can test
  the next version there, and on the T7.

Could you send the clock patches (01-10) as their own non-RFC series?
The T7 clock series would depend on them, and it would not need to wait
for the DRM part.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/

Thanks,
Lucas
