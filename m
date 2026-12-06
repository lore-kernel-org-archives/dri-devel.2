Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F936606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClWZTuxI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23ABF10FC24;
	Tue,  8 Dec 2026 15:44:16 +0000 (UTC)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 199EB10E02E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 02:48:57 +0000 (UTC)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce13884dc47so173919a12.1
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 18:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796525336; x=1797130136; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
 b=ClWZTuxI8Trn1y+a77f+Z7nhWxKBinpmy2w6069wpOj+Qqhj/JSbI9nAk563dNayVX
 l6jsCbYWHTqWwX4ABA4KdVhaiEHRoLmJcFKSWaUbZmso8Ff9o4IQkmZ8k4OfzGYFo9mG
 NjurnPE22BksvkDEoGtwhk0UyYW6rhOoLcEZEJIHAStp+ZhaSLkNXmJoJUHJCp1mOcCL
 QXGXjGc4NOwlU9WRzKgdKd2YJP5MvqG8nj8uFMLAQTESLjWz5vMdIO/JpE6lXzsPoVZy
 7wpKEqwbUnJJTba/BQnqIc3uVCUy3cv9NeLOOdV2cIhgAVzvYtwXLtV1dtbXBN/lCdgn
 tFZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796525336; x=1797130136;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
 b=btNH6KrZ5Cc6gF4daqvs3bcjjObENCRn3tRJhnq3XmuXgWP2pRFZjfk785uD9CFz9P
 zLdpqfUmNe0Oq+8aWuI6V7Qv7hrgWq0DncrB6tryJNER0YqkccuiID/wC3UGJTTnBzZc
 5V/LewBSOg7g4WT2RXXXhLyCHupeh9B2if/u0ohIUdJMvThF+2as0rLGighYk8vELNs/
 tZ0eBrnlvppciVRquEkrHp4a7GN7e3KmegYLZyzu/YEyCJVxAoE7Cr87aKv19bOFpmmX
 f2PovEgxFuJLOoYSp/QB0tyTUN86JsiGL+otlJTxVMCs4/6c5zxkZhyS2uxRIpdxSIUS
 EIiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHJACAG5/PaCpfTgV7bbC+89wenyJsm6uSiX63PepAfaCryzI93J0cQCTsUjHO0Fcdcg+qRsRUti3w=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9xDU62QufXNP+ymHFq+KkcjVtWm7kkOaTZD9yVT0scfJcCjqK1
 5+Qj3MD5bhSIy7lCgJUxB5pU64DEZAYi+Y3tdV0sYH4FTxypm+5pI7lE
X-Gm-Gg: AZFdTZcPGGWXFH3/rwEK8WIbUBG36hGTkfJd/5Cm0JoJUucxZa7pm1uHnBij8UguGXg
 E6QUEiNAdILo8YbKWUQSpMPxnHFgytOaUaTJlIp+8gnZPsvJn4ahDzwu4WUCGsz7MI677yvXG8r
 di9RX4ChhMCwQGDsT1CkQTDq66Nyig306tuljE/AAXifFPIRwCSvt43hjN2/9NBJQM2RstTuxi+
 WYOXfgENmuzX71BOxvZVVRI0h53Px8zW8F730fx44P68quXNyg9TDO7WTHe91jER+i7FkS1JD5N
 OpUkD3qKfPOT7//NVLqzw6yThxoio+rZefIsk4WH8VNRmMY2b36U3/sGUqQvpuEy+BicMYoCOmD
 5jhe/B+ouZM2+aI/gmtL1WFMRVEiZRcucZixuX7HOI8GZ9fHlF9SIx39pBuM98uVPqePBSU9mfk
 fIAuVe+kP0TXKCd5PRqP1cW90rug9NtwtyNuBhoAarGIWpoQjZVZlGfLVYJ/3Hj9m5zOliXiaPy
 eddiVLfpTYKvXf2dh41OBq9mjJpgFXlVgztO0SU2T6/+DF7/l+qCm4Jff6MGV1dI6Sb5siaIJV2
 jy76S0GKXsQ6x9JaWV0w+UVrPMIlQ87dC4dCMnmFP3Kf2ZVYSiAFQm3imPocviSsre78jqk4HtJ
 +2w==
X-Received: by 2002:a05:6a21:7018:b0:3de:b95:d50f with SMTP id
 adf61e73a8af0-41561939178mr6171889637.24.1796525336522; 
 Sat, 05 Dec 2026 18:48:56 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.49
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 05 Dec 2026 18:48:55 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
 Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, dri-devel@lists.freedesktop.org,
 driver-core@lists.linux.dev, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, Zhiqi Zhang <zhiqizhangg@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH v3 2/2] ASoC: codecs: wcd938x: deselect mux on probe failures
Date: Sun,  6 Dec 2026 10:48:33 +0800
Message-ID: <20261206024833.37825-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

wcd938x_populate_dt_data() selects the optional us/euro mux and records
mux_setup_done. If a later probe step fails, wcd938x_probe() returns
without deselecting the mux.

Route probe failures through a common mux cleanup helper once the private
data is available. Use the same helper for jack reconfiguration and driver
remove so mux_setup_done stays consistent in all deselect paths.

Fixes: eec611d26f84 ("ASoC: codecs: wcd938x: add mux control support for hp audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 sound/soc/codecs/wcd938x.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584b..0ceec20d26 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -3167,6 +3167,14 @@ static const struct snd_soc_component_driver soc_codec_dev_wcd938x = {
 	.endianness = 1,
 };
 
+static void wcd938x_mux_deselect(struct wcd938x_priv *wcd938x)
+{
+	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done) {
+		mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x->mux_setup_done = false;
+	}
+}
+
 static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 {
 	struct wcd938x_priv *wcd938x = snd_soc_component_get_drvdata(component);
@@ -3174,8 +3182,7 @@ static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 	int ret;
 
 	if (wcd938x->us_euro_mux) {
-		if (wcd938x->mux_setup_done)
-			mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x_mux_deselect(wcd938x);
 
 		ret = mux_control_try_select(wcd938x->us_euro_mux, !wcd938x->mux_state);
 		if (ret) {
@@ -3487,17 +3494,17 @@ static int wcd938x_probe(struct platform_device *pdev)
 
 	ret = wcd938x_populate_dt_data(wcd938x, dev);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	ret = wcd938x_add_slave_components(wcd938x, dev, &match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	wcd938x_reset(wcd938x);
 
 	ret = component_master_add_with_match(dev, &wcd938x_comp_ops, match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	pm_runtime_set_autosuspend_delay(dev, 1000);
 	pm_runtime_use_autosuspend(dev);
@@ -3507,6 +3514,10 @@ static int wcd938x_probe(struct platform_device *pdev)
 	pm_runtime_idle(dev);
 
 	return 0;
+
+err_mux_deselect:
+	wcd938x_mux_deselect(wcd938x);
+	return ret;
 }
 
 static void wcd938x_remove(struct platform_device *pdev)
@@ -3520,8 +3531,7 @@ static void wcd938x_remove(struct platform_device *pdev)
 	pm_runtime_set_suspended(dev);
 	pm_runtime_dont_use_autosuspend(dev);
 
-	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done)
-		mux_control_deselect(wcd938x->us_euro_mux);
+	wcd938x_mux_deselect(wcd938x);
 }
 
 #if defined(CONFIG_OF)
-- 
2.54.0 (Apple Git-157)

