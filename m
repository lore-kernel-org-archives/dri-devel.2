Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947AC606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lece0jO0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B61D410E155;
	Fri, 18 Dec 2026 07:50:14 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6545F10E155
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:50:08 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so14564385e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797580207; x=1798185007; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HzGSxFBbkN1FGjbRbuYaBDFDGIl8kHHUEfPL05mXQ90=;
 b=lece0jO0tC6Ltkkl5xPZTh6MYy8cn8tO8zboLkh5Uz3eSp4jJHEcqJ4TueOe5qpG7q
 PZAJCxZICzrfne7GcB6V1bRYciOtXl7n809dJqN2KnkGEH1nvJeu3MGFn+tOe8eyJdUp
 cTJQv4pTwcr8vWoo2TgFMJlGywayhi1erRvFKM7YInwYdKOQbpS2sTtchL3KCerXe5jy
 xhRBT67GxDkigoLab5Hn0Fq1sh6+HjRVOMqi+EfT4JdC2NEj1N3Aq+vvmIAqbvLRJMdz
 P00ReWhZWk1w1M2BkuBYYd6vSVdSHX/tlDGr8PHjSTeBGewoZuw7W8npErNy2L5Bf3+S
 5SSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797580207; x=1798185007;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HzGSxFBbkN1FGjbRbuYaBDFDGIl8kHHUEfPL05mXQ90=;
 b=K+6gFrmSj9YvhfgaU5mNT+n+jGk8au/dBAr6V7O7R1hZ8I+cwe1S0XbTHJZQodY0xO
 egivm2FdRWIZEdxi/7UPpqgNUDQVerTEA6XyCfLt3eFz7ANjwe8l+gf43BiXneryo0gG
 Ptq3oiASQNpaxJOlkYlkCHglb+wb69zuuanWEwLbkUVupY5HoQVQkWoKeJewH9RjZhm2
 +EAdnECAYQwpRhsN7mlN+nS1RZurXfODu3oI3fswsXjVz92uRZJomB1pFRp1mx4aYJau
 uRlWpQTJQLbhNNOE/qd6+lKbCo22jo8jqjQ3GABBc23h73+7W11uT2U8JRfqgTsv0bsT
 U/5A==
X-Forwarded-Encrypted: i=1;
 AL+hErFKVb37A2I69WigdkyZie+cRUidoxQ2khzy9WNeb/9QINJ27OVY5dOye3uSfQkDGTD0omCPQrR58Fc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFV5zfGnJ8ldF2AfhseLSxdpqUZExa1++JYSli2knkCsK+ybVt4
 zXGtCfrf09GEiI7VRglo7AlDtbw2HoRTA3U2ITL07pmL32QVBqyDlzMl
X-Gm-Gg: AZFdTZdC6XU4Cx3TMuMvRmSpVNTDlnaJPYavJyJ0RUGYNOxiTxGuh/Jr/XNhxdsRChl
 s8FO82J+hJ5Iu8/25bXC6dS4kImqtc5RV7Pb22qhrseqVRcByIPcsgVTqMCXovLDejFb/ilB99a
 wklb24u+jxHWTO85UsHc3mQTfR9bcYk8gK8Di2Zg88LsYzxY2tUW853OQ23BXCeZvp7sX7flmW8
 OyBXNQQwuvdzD3FGAB9bGnXY8Eq8W6sdfhZL65ZKBPwaDakDTgMQDsY7qqLHoKlQdbZL18Z9x5y
 mXwvWlnEqCEvdMqoZBu/uHkUrb7n+0sgY0UgGsBWN+ep+2zZFNIDAtCmqlzC4m8JYVyUC6hrsCV
 aFqTCNY4CyRxKPV/duqcTTHVg8rKgCRw0O0M2wWvLXjT55C5otLobpX/16odurJMQJYv4jqLyIM
 IyApJ1lQ1x9/H7pQ78oefDfseY5+So6j/dardXSbBLv7Iov6NNPqSctmUqsSbMKG93SnardF8jp
 r6dl61eqe1ZWelLvlDwllAjsTQkUhScTf/x1cArzFsPLo0I2ac2EFkuYNoqbPoWidqmqCrqz7Sv
 CCcFxK1o6Hnh9IlfdgBNcghliPB3os+FrP+QI7F7X+rYaG+0XLIiDBISFhI=
X-Received: by 2002:a05:600d:82e7:b0:4bd:8377:c249 with SMTP id
 5b1f17b1804b1-4bd9df4bc21mr85333685e9.3.1797580206434; 
 Thu, 17 Dec 2026 23:50:06 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0ebf1e36sm7686732f8f.59.2026.12.17.23.50.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 23:50:04 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20260928005301.367977-1-matheus.aalmeida@inf.ufrgs.br>
References: <20260928005301.367977-1-matheus.aalmeida@inf.ufrgs.br>
Subject: Re: [PATCH 0/5] drm/vkms: support more formats and fix RGB565
 regression
Message-Id: <179758020148.36158.12732154210770195172.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:50:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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


On Sun, 27 Sep 2026 21:52:56 -0300, Matheus Alves de Almeida wrote:
> This series adds support for RGB332, BGR233 and BGR565 writeback. This
> is done with new helpers added to make conversion easier. It also fixes
> a regression in the RGB565 write conversion.
> 
> The argb_u16_to_RGB565() code currently truncates the resulting
> channels. This behavior was originally fixed by commit
> ab87f558dcfb ("drm/vkms: Fix RGB565 pixel conversion"),
> but the fix was lost during a refactor in commit
> cc4fd2934d41 ("drm/vkms: Isolate writeback pixel conversion functions").
> The rounding behavior has been restored using the new
> argb_u16_to_channels() helper.
> 
> [...]

Applied, thanks!

[1/5] drm/vkms: make argb_u16_to_RGB565 round resulting values
      commit: 13d8b253a89980e07832ef5ed8e732ce19728c53
[2/5] drm/vkms: support BGR565 writeback
      commit: 05ec9ff2167ec18724ba25f676d694b7d93e112f
[3/5] drm/vkms: add a helper for channel to argb_u16 conversion
      commit: 3d50b0358bb1859f5304b6f3312a546b03ee28eb
[4/5] drm/vkms: add support for RGB332
      commit: b0cd7e941cd47b68f8da39eca831b9df73055c7e
[5/5] drm/vkms: add support for BGR233
      commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

