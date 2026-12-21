Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9011E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcDb1FRv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E416310E336;
	Mon, 21 Dec 2026 07:10:13 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A603610E336
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:10:07 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso2273131f8f.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797837006; x=1798441806; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TLiC0tOD2HA0A+FkpYB5UE81vNsZ3ljzvB8cY+NLRww=;
 b=CcDb1FRvsYGSd0LYgxo34J3MMcOkFWnCXHW7fBR0N12w6hTAjkw852fa9T9KL53VmJ
 QGOKJzTy2JFb59mmm2uyz6hEbS6dI6uhhjAd4x7tzZWlpPk5Z9iMx+00Hb2ORo8ScJej
 cYF2qEYLtZeXHFf7yFicRO0sQ0lssKj6JslAcvYo1y4U/sGzYTil9f76VN2MYeActl7L
 MBA+LuljrMbkRSG7ePxFxpIGdWHcJr+OZLold54UAMc2BJgKgbrswaqysaaLbPvy8nrX
 Cv/7xL1L3WLnUWzlUcNSxq4JSs4YnzxkK1qUyDye9Avxy+a+rTEMYDhyZTe4t1dzhoO9
 cxRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797837006; x=1798441806;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TLiC0tOD2HA0A+FkpYB5UE81vNsZ3ljzvB8cY+NLRww=;
 b=RYVi8np4dOM6EixBymDBOEDkZ1d0U7aig07+qFPWGD9ZnfWdD/lVp2gKF9Nmd72i8a
 kbFuZB7HYZ0IC3dtwii/ZCQUvjVaWH50ofD7KFBJocle9YkDtuxbbWlmRruvip3Bq1yF
 0jTTc7AJumC1DcGYHSTBQuMlFnDun1+s/ME2sWa2DSAETa6srYvuyIBLxissMdZwiKqe
 WuEROlIACeW1Vr7y9Vqev8gI4zEWysBkhNkyBZJAxHwG0fRjrcAw8J3qymmBrmbp9euG
 tlYch6kQ66X5gfTpSZctG+Pei7gyAW/OB9K31DCBNZWLirr1xm6Kerg42gzK8dcdolVS
 9ZqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFpuKCTWy/NGUFckF+zmHnrIQHcAculP+1MCjCgwVkKPEroOFoDbVkMoMnMmOhM9QSp+lvGeTTbNVA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE7fSlhPHjItSN6+bQWbRAERVMlX8m77HSDcWQ0YqhlO2SNeetq
 t46xJ2r+4Ym5ICXXNzR4LPzhz1J2Koft8Pa3cCcoijETHvim3YA8k8rU
X-Gm-Gg: AZFdTZdoHeuKXUQzEI6bHJYke8yUBBiORcGyVK8Tn03BFjDLwVqaLC3apKUs7oBSP8k
 hXa/tCcAEWOXQF1lOQzxuuMZEkLfvriGky72L2uhlAcz7yOLrLFDcGk3T/VaB4JgPG0baUF6GZB
 jzrLCmOSeqXfPSGf15VJvKpSCiDAtiZgt9CXlH71plpx5Nle5PnoSv1iIh0AG9wORp0/Yf5V1nU
 WC5H3x2EUkBBmi/FMwEhR2utJk5dHKZsZQI1/zQDB3luYgEI6rZLqzJ9aH3xL8z41AjtWliPEWU
 5LQwYKNmiYYgfhbWi4iRInWhzSVc3wt//M9QRVtT3ecFIurflZHUOrB5B2e3+nVcGMQmpU6ta4s
 u9+AZDretU1Xige5DoS/36O9bTTwoYePCdE8c0CZRguQ4KDbLD+uFkK0SJt/CjMX5TCGQetgWC2
 mA0itLOWUgPpixPbLsofuMYvYqokQDlyFQh5caDQ+iwF/U5UL6sCeOAozDb6V8UFtFHZhRW695l
 6F/NXreDwulUMy+Sy32OH+vtpYEzdDS/TK5hkWhKPw1B+Z6+k78kz95Ok2mZpUZhgssOhL3l+OR
 i+5EvkzRd/jLyiCeNOVcCGQA15mEaNhy+NLAR9cvRBPfLkG6GmDvNL2szi+P4OwBp96IWuss7z5
 HV4Xn
X-Received: by 2002:a05:6000:2204:b0:4ed:b752:f36e with SMTP id
 ffacd0b85a97d-4eee238c5b3mr8926525f8f.40.1797837005187; 
 Sun, 20 Dec 2026 23:10:05 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e03e7sm15186552f8f.33.2026.12.20.23.10.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 23:10:04 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Linlin Yang <yanglinlin@kylinos.cn>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Leandro Ribeiro <leandro.ribeiro@collabora.com>, 
 Daniel Stone <daniels@collabora.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217120448.790271-1-yanglinlin@kylinos.cn>
References: <20261217120448.790271-1-yanglinlin@kylinos.cn>
Subject: Re: [PATCH v3] drm: validate plane formats at device registration
Message-Id: <179783700181.57117.5947058623903173454.b4-ty@b4>
Date: Mon, 21 Dec 2026 08:10:01 +0100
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


On Thu, 17 Dec 2026 20:04:48 +0800, Linlin Yang wrote:
> drm_format_info() returns NULL for formats without an entry in the
> format table, such as DRM_FORMAT_R16 or DRM_FORMAT_GR88. A driver
> that exposes such a format on a plane without a blend mode property
> crashes at device registration when drm_mode_config_validate()
> dereferences the format info.
> 
> Core already rejects unknown formats at framebuffer creation, but
> never validates the formats that drivers register with a plane. Warn
> about unknown formats in drm_mode_config_validate(), and only report
> the blend-mode warning for formats with format info.
> 
> [...]

Applied, thanks!

[1/1] drm: validate plane formats at device registration
      commit: c4b75eeff93cf05527ce68286612324f7ba2e084

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

