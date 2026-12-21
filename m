Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B81606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w1ytOI/I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 892DB10E2F8;
	Mon, 21 Dec 2026 04:56:26 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C04710E2F8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:56:20 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-1b546061d58so9756667c88.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 20:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797828979; x=1798433779; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
 b=w1ytOI/IAhia05KUHrfUwnWeN+GBr89jaYJbsBAxJxrjPDag3I8qVqQKjgj1ll+J3e
 7U0rRiP5Eki2CAWidwMB5FrCyj77VbTAmnoeL+3PgN/aG70cnxGNPH4Qdrf+Rt98QLTM
 TCMULp2jxXIHYKO/tfcerSZM5UCwlIgYfGKfj/VnJvBTQOAkt6qqF7JibrpuSGmRJOvW
 oYU4tSsBkf/8vahIFYSE3jENLCsB9NFLZU3J0QTnYXTjC1/0XyJl1f91sgsW7C5vqy+h
 gHDOa1QL029b3Xe2dX7xzpXEz+Rizz6Ll4ZpguZmWZiKnJ5C6SGTJu3WOhJOMrE/AxGY
 enPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797828979; x=1798433779;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
 b=1/G338G0Xro8d3UpW7AhsSNVorhikn9pf+Dvf12kOx56awpBEsFJc9Mz6AlSwqvsWb
 AfYPoGGgVuAmSlbLyItUSTh3p7paXHVBCNF1LMCuo1VRj5EJDZscfjmg00yPYgs12iZj
 znAdGRefsNXsAXA0vXsLdiviTOiVnK38/sAWhBMkwCfxoUWIFdBHKzDenD/zvjSLwTNS
 q/E+rW+sun6LC0JYnKGbGAtCRRdjOmUFrfApZk7NXu4Tq4wWrY6IOqkWVxMkjOCZ2m6O
 DwJguIDmIza4m1z6y9MC/IYifXxCEHW4+aIaXgCu5l13/pTxQHNRPULUBvOw4wd+qVhR
 MeVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFcV5yqDjjna6qlB+JOGDAEZfOI4sFwFkYPghvzv7J4cX7aDo+/lEEvPV3hJRE7y1RMY9JqtacNidU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE5235nF8U53RTWnT0VAaGCX7AldUUA6cqEvRjw5d4eZHJGSrm5
 rrVe0oYqVtg8tlqsl48VdX8n1vlXATbQrkTsvu1y4wUbw0uDGouahhdUfdromlzfDeI=
X-Gm-Gg: AZFdTZdLXDu65SEc5ExKNIOvi9dIxG8bur2uzGwORsp/uZGKldGSC+Qp8xC3gzJch53
 KR4Zhm6lwWYEIlrboVb7IMTjeyEj4ud1+S15eW5mhe/co6gEjzDztqN7kOBrVkENNXLjrdVO0PJ
 qGfxnl++NhT/jmnpgIduz6ew0VdTn+ERptZ3J+ck/hm1x0CFnx54PaSzHPr7698n5Z5XBDQXzqf
 Ymixf4cmgztGTN0EG7VueoKfVMxdVOnw6EWzXE9JJBCFjC8DfDbz9Twxw0auzA+rSpazrkAMRLZ
 L6HE9rVUIRFnOnbLHnvs5WXESAC3xR/foUD0BU7ZDjRSxgKX//kVBMCtt2uN8hysXBTQMocFWv2
 UwQoDznIXJ9hOJEy+zhZ12woDVgmV5XNWA9d/sO4zLb9lhik1T0CShVJSKwRUpHXx2/lkpe5FZf
 LASaumE/OEbXlWBp9zyqldgvuPPuAHrPcKanu6yDilZqCXfXIrfhogqZ3v0Fh69iEUACFrEREGR
 nKctoujnBW7EAcpao3m8CXgfTDFinI2foHktyJmBqqVb7ZVgNSkplXsfgUO1NZpzLDlNr0+b1hN
 EgYitQ+bfSgfNHjVNRdiwrV+UnB3sqUuwzjtC1rYCObzsmvYmlk=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7983:6b0a with SMTP id
 a92af1059eb24-1c1c1a16113mr5175151c88.7.1797828978994; 
 Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Received: from localhost ([122.172.87.76]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm20093652c88.12.2026.12.20.20.56.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Date: Mon, 21 Dec 2026 10:26:15 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Subject: Re: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
Message-ID: <ayixb4IASHg-ya75@vireshk-B250M-D3H>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 19-12-26, 01:05, Dmitry Baryshkov wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Some functions may not be very straightforward to understand:
> add kerneldoc to some ones in order to improve readability.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> [db: document the cpu_dev parameter of qcom_cpufreq_update_opp()]
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 55 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 55 insertions(+)

Applied. Thanks.

-- 
viresh
