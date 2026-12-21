Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBBE606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=fXjjMyTu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 372E410F532;
	Mon, 21 Dec 2026 10:50:50 +0000 (UTC)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com
 [209.85.208.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5419810F535
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:50:40 +0000 (UTC)
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso4217908a12.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797850239; x=1798455039; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=65z7L1Iz1SYZBoumhuG+irn9q2eEr5dH1+24TF8zb30=;
 b=fXjjMyTus4JAHKR1aJ3Gqi4JuUJS7QiPJRkRzt9mKQeE08leGX+GezQ7vP6dVD9Cw4
 wWKkmYqmE6Giw4Nn5355Bl40VGFJuxnTp036n33DtIoRzoTO0cLAYJrrh3XL+80Cg+QA
 1CwDc8q+JJTH/TZE6+oIQHUEFFpf5yEZ8mTY2b2a2/sqB8iK+lMCv1bGbI03hUBDyeNM
 o1/ltetSsV7SC4QRAAQRp6yV4H7O0jhdx3usAratXg+Qh1kfmEOyfagPwbvFcDQrsjO9
 ctuJ9cuUkbZCOLmEeViptXByeqIPXcEpyXmVwv3OFcm7bgno5YKCTIzlKzCNM5Fp7EQX
 4GiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797850239; x=1798455039;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=65z7L1Iz1SYZBoumhuG+irn9q2eEr5dH1+24TF8zb30=;
 b=bmw90gmlURo4GvxccuZh1ra13A9GqK6ENgRE7MHMBr7nj4Euweee/VfgrNpEPT6iiM
 Cz4UHnEiXOYFL+O0nMA06ubV9D8mLm4nfjOhD9ST+hMo+iYRMZxPtWPDDbgi52/WNWdi
 +SY4LU2oJ4AvOnB/Jt8s0o7zIRU9hTzgA+l+4VkqRy+bCnFuV3QZC0ki9eYnKFO/oXeM
 l8eCu+iAHL8JE+Q/ppaSsy/2JAGnb9QC8oYwv1mnIsp6myUKcf8VPbwMqbhtqzalH7J6
 VveCVDGwbzkcUJD1sTOfPbpuVWGqP+YH0zr95rHwk+7u2S3a26rDkhNLkltglURzPClX
 u51w==
X-Gm-Message-State: AB4q+uHLHQC5rQu1kN074JBopclC9XTctv1chNSMb5FAKqE9NnY7JMr1
 YZzXHhe7/N3UFmFvkq3a+Kb7mPbcdPp6Eid7PJf2ihZqGicASCMjxQPglz+FxvhHf+k=
X-Gm-Gg: AZFdTZeS+vgmRtMBlOeGa6AQlrC7NJYCVBDo8o806Q7vA7XzW4gDbMfLax+b5qOqEOW
 +F4iFaU/q4AYSdokpAq+7exgHVb+5m+vfePdsbAbF0X668ldhZYHcFoP8gXPSDcgYZxx3UtE63B
 4Gl7jDwsCiKIYJt3nqi4//e7qKVy/oWbIikhY9uoxsWnfk3EH/wJI5PaTnV3dyULngHSWy7IyNs
 4RhVdC73QPRxpYKsrJPMC7otymBaxoP6Lfq1Ol3PzhbhLwbFNbU4CTaD5gcJj95PPh8PAEg9EZT
 +CsvDee0e2bLSNn7KwEthSTJ5/qq5oaZbk/QQqWOjyn8XpN1EuIEKWYcdvybEQniqPl0ZyE6u5B
 cnnqPrhUfigfDpdvBXmaycTZZ0j5JTT5+MqozREza2CbaxeZCDKmPo1sU4Vnd145Ckj3qQYu6Vi
 KQs2A2WBGd5oQRCKomRioFg8p6s6PAXzgUZtoHNa3yH9oDHBSSHez2v8xGpDvt6MWm46jLpAIkd
 mxEK1befiouEUVYe/F3qxY2gJcgB/K4kf6FjzcP5EmwTAPHlt3XFSOAH8RKsZpZB33I7Kbuvq3w
 cJ/cAQcXXfsAp2po1Xxr/a9egnF4ZdfJx/ArJwf8QO+I+AjTUg8udHVhvgquktWueWTFYgq4JlC
 1Xi2bvlNK7reZz5XptlMI/vlkFeGmzgc=
X-Received: by 2002:a05:6402:c50a:10b0:6c3:950a:1d72 with SMTP id
 4fb4d7f45d1cf-6ce64987867mr2249285a12.17.1797850238688; 
 Mon, 21 Dec 2026 02:50:38 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae.
 [86.98.194.229]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:50:38 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 14:50:24 +0400
Subject: [PATCH 1/3] drm/display: hdmi-state-helper: Reject scrambled rates
 without sink SCDC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1830; i=alchark@flipper.net;
 h=from:subject:message-id; bh=I+ua6WAoOErpR31BuQb6TjhbTXfhNqwJwpFlJHJUAmM=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstSe3+n3deWB1BWnGc19NFRMvZ/GThN+vzO8Ona7o
 ezxZyLyHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEy1QzYjw/79m9dH+d9ceea/w5m7MSdrJk2ZH334kkLZarOGf3cUyp4x/OFYnuf
 O/uXQnmtvX89ar7JFuIqF/3qYy5KQ/9mn3qXzC3MAAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Above 340MHz the TMDS link must be scrambled, and the sink is told to
expect that over SCDC. Some sinks advertise a Max_TMDS_Character_Rate
above 340MHz in their HF-VSDB while leaving SCDC_Present clear, e.g. the
Acer V277U, which claims 600MHz. Such a rate then passes the atomic
check, and only drm_connector_hdmi_enable_scrambling() notices the sink
doesn't advertise scrambling, failing with -EINVAL at enable time. The
source carries on unscrambled and the sink shows a black screen: on the
V277U this hits its preferred 2560x1440@75Hz mode at 10 bpc (371MHz).

Treat rates above 340MHz as too high for sinks without SCDC scrambling,
so that mode validation prunes them and the output format selection
falls back to a lower bpc that fits.

Fixes: 23eef7a1c5f3 ("drm/display: hdmi-state-helper: Set HDMI scrambling requirement")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.org/
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index 7cdb7ca3dc12..0d56701611da 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -566,6 +566,11 @@ hdmi_clock_valid(const struct drm_connector *connector,
 	    clock > connector->hdmi.max_tmds_char_rate)
 		return MODE_CLOCK_HIGH;
 
+	/* Rates above 340MHz need scrambling, which is set up through SCDC */
+	if (clock > HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ &&
+	    !info->hdmi.scdc.scrambling.supported)
+		return MODE_CLOCK_HIGH;
+
 	if (funcs && funcs->tmds_char_rate_valid) {
 		enum drm_mode_status status;
 

-- 
2.56.1

