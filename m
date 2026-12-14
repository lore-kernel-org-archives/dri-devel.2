Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D814606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y2WikED3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1332E10F377;
	Mon, 14 Dec 2026 08:52:36 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B2BD10F377
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 08:52:29 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so1647957f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 00:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797238348; x=1797843148; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
 b=y2WikED3ZPG8Hk71Z4H6OrSOXQk9FpBnEMRv/Lx+0Z+m0XpifBhECGk7ShMSkvrmTW
 sdeBRjpBsuJH3Jy1k9m6JQjzGQXlhSogU8W1GF0B6MkY0bjSwjpTK5zyv9nn99Xs1wIi
 nmFQsAXMMkLc2+l3amr6TJxAsImqc2+dVUyL51NCjE56e9Ct4uRF2v2zo+YFrySaKem4
 vXSBtHg8RRPqkrx4JDnPA2CZHR8CnB11wD7j7oui2iqFMo976E8IPBCGw6uI3vJQf8LO
 vi5bKXV550qSP6V/V9CYS7p5BGXpypNnBJ4e7rP7cwrQ2nJ5Q7w+MQzXoY0V3p9fWnuw
 Jydg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797238348; x=1797843148;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
 b=S+kH4Y7TF1GLsoOeQU61KC3g3E3mKLgyixD+SjjOFW6L4Yol+9kn1xUGncXxQNz1CM
 rPwldx/ymD19VG32XLkipty/k8gLcBgMTfPRpUjbY6dXWKP7ZniaHlmuRNA3xU/Lyq+z
 XU7eAa3B0pg6/cCVDLhIHATVs4ZaXHQ3erSmnP+FoMPUt2Yb7IBGpqlMkPi9N60IaJpv
 MBtfV73yhtYgsXVVvQHymAVVb2lYxPq6AmKE1WES6zjXED6mc03P+ksQDfBp2b5/2Cjv
 IjbdtQk+kaXnHZXDnglO/Kxi/Aslc4ncP+UAm+gnsxJhNN/4W7ayYcOAd50W7HlRprIe
 6JrA==
X-Forwarded-Encrypted: i=1;
 AL+hErGUpu5YWzlmrDK1o/4ZT91UhNVI+sphGkU7+iJlN2OWvrscHEkp/6OJY9gvrPkBNr2h+dm2nkqHWTE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFBKqyJUHDEKs7w1dVpAk2mHO1O9cre1supTPOeY2mi0Nf2r81m
 OoWrtstWb782IBZP43eBa0iMT3eFfwsYTF9AXlTQ4Sx/lYiIMX4evDdesH83VsF4Ezc=
X-Gm-Gg: AZFdTZdP0c7Ahd6k8p4IlG/8UfRXfWSbzf+mSRzPR17SqYU4XnbO4VZ5gm4p/ob8UeD
 juxKyJ4en44YUH3pSBhncwqhYSPLydoDWHBtl8KzWf2ts6SiGiQi4XOkgSQROqnELnreGwV5VUv
 4M+5EY+ir73RoGF5QvXraPzk1hK33ChqjU/7SFD6RR99m3KgWTCIv7xWvozBx2qtFgAUL1qtyqp
 nP++O6/OSsJHyXpLgHicOaq98w+uE0A0YK7vLMM1wp4keDW28v4A8xwvaLuak7pd+pEDOT12gLe
 Wbl43HCsb2tYvByDkdmQZBLIx0sPR4ZDC4y5tLq/JfT0WV2SKtF55hspE4W7FJ8nO1w7tMPQzFS
 An8rBHbEAUMPjno4wrCbzGLzcUrr03A5ym3a2EDSkNqJk1IhEhy7dvlHTdKJEQnEiqH5AkoOBYr
 PGMTh6ZXUDicy3SE5uw1marJrbp7UOY7Lmua8di4jFSY4Hhrt2MZ7RBiucGU0ZcfQQE1oUTqXa4
 NrlooyXbzA4EOH6qZHvGSGv/iLNeMlNz+RoyJ1jdcWBkx+2Im42xF7NUzIYIz6txca/ohNDf+Ll
 2BjJMkstzZuSRLsCk8m9jGMpksecWh75DZIiHifaBElmvdbMQjrg/FHl4kQkA+V0cegQVEM=
X-Received: by 2002:a05:6000:2c05:b0:4b6:2bad:776f with SMTP id
 ffacd0b85a97d-4e558708269mr8658968f8f.33.1797238347605; 
 Mon, 14 Dec 2026 00:52:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9ce04sm8012800f8f.40.2026.12.14.00.52.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 00:52:27 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
Subject: Re: (subset) [PATCH v5 0/3] arm64: dts: qcom: add the Xiaomi Mi
 Pad 5 Pro 5G
Message-Id: <179723834678.2159851.2757046192208131085.b4-ty@b4>
Date: Mon, 14 Dec 2026 09:52:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, 07 Dec 2026 15:16:55 +0100, Dawid Wróbel wrote:
> The Mi Pad 5 Pro 5G (enuma, 2021) is the modem-equipped variant of the
> Mi Pad 5 Pro (elish). The two boards share a design, so this describes
> enuma as sm8250-xiaomi-elish-common.dtsi plus the three things that
> differ: the board ID the bootloader matches on, the panel compatible and
> the WiFi board data variant.
> 
> Unlike elish, enuma shipped with a single display variant, so there is
> one device tree rather than a per-panel pair. The vendor device trees
> key the touch configuration to a display maker, and enuma declares a
> single entry against elish's three:
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/3] dt-bindings: display: panel: novatek,nt36523: add the Mi Pad 5 Pro 5G panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a9083f011185065cf8a5118ee16750175cf130a3

-- 
Neil

