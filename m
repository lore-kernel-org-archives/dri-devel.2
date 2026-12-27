Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77874606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDGHEk3h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F42689C48;
	Sun, 27 Dec 2026 17:52:28 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DEBF10E00E
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 12:55:00 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-387486ad5abso8412432eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798376099; x=1798980899; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
 b=FDGHEk3hyk5ACxlQjkqNy+eVb6IbIjJqtWuXsslqxaAY9+1kU8k/IOoWZasacLTNSV
 PyVil4SN2sbHZv0UKP+THK6yA9miSYjmI08/kzqvXc4QHBv8zlNtiqAqGuN/E6QCUGQu
 f9dzRt8A+563BIxszh/a/qAf3OsoRTO5qHuy6ZerTx5an5f8hF/gV5KOo69TLQxFe77h
 gH607Ckv+m8//pYtEpc2GNlWLYx2lv26Eny8MY95TTQOvIglEB2WNqB7X7ZgrpTpL0vr
 zzEPAOvQXDn9iTYb3y8dpwDHNk9O1Dh6wsv/I+DtEVAVBZdx242TN0NJ9Nf4/H8s3NWN
 krFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798376099; x=1798980899;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
 b=b2cALDPkxEa8c2+58i7eERjzAaB2BODZqT4DPZy1OvLfk3iRYvUh8ROJYobgFluHTi
 9AY5UixzebvrNPk60iScUAU3qErJYDbYkvVomSBXHih2blzsBsw0SEJHy3KpiddpC9Rb
 ZAbe9cPZ4i+7bT4SgCem9GloYwqerUYpz70pvWdyrRGO62yYIJrhcmUPCcsR6CWXLZSp
 a3c9UF0b8RP3QJUlkXZ98NLUz+QDhXAWQO4OYeZttOMy9QkFlb2MvZzzWyaQjvkwYiph
 4AM4C+DHMWRv59KawHi1sP3NQ9YSwkHo4M5LWcz7Sa3hF/jK5VLGToVCJYmmyng5dRwn
 kTjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGx6YMH5C4B8vxPFieBEMsMbEvzqF7Pta11s0asdAWZaSFFMK1xZsP4h8ea3KVFAvhvRJfKV9y6pag=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFR4NkewpVBSSoB1gcMxJOPZC4ISwtKiOO5R7TQDXOBy1KuGw5H
 Jyi789pHj2fHMOyOBxOTw3iILIcsTcMiaJiWGuMU+9Ch+s24srUne3jF
X-Gm-Gg: AZFdTZchDWH0MlMSCpK32pwnVbLMz+pqO8I1qWA3nGOvH61P3jfLD5RU3YSynPBFJwv
 35SPuJSbTsJViSJTitMT+B1eZPjNh2SC7ybLm0PCjS9XLuh22sY1A9N9RIjhUPTE2pUH+hYshIR
 QyszOcviDb/rnNw+KMlY15xVeAEMlC7D/1RGJXOLu+9yEwJo2KDfPMfcXcwuiOc0xbUZ9jWNVOZ
 XhUejj9oXLaRL7YTHUgfRHT94mdb3hiAho7aCfVi1jAVFAKtQ9z5Xd2cTRsii9h3m9jng9r700S
 73yxI3Alhd+QjC59ReduQulpgUyS1p4+fbEcwP0gB33CyZnrjEIYGNgzJdrMgZLnzmP12LBVJ/U
 VMrFYvi/NRfGhzRCKApqMpL+znYGhLko8SnZOePMow0NUhB/3eugPpSvMyjMAOjxu+X51i5unt4
 3l5Z6kk1FlH9Jt+UFdIL+Dr65VWDINlFifmEIcxcccpMNs0dE2FNak2lDCDdMCcEwyC1DLEBRuC
 6Fv8mRDC2raBHsRr/AOQyNclCE1b5Mi4bHLq0teFDpkfANOR0NsdCdEKIbT3EI9PXzzqKWR0GDo
 9tgU2Kwlbv2/nbEBS0wP97FRN1MNSegAE54r11sJ0r0D3AtnU1hNcl3BcTnFkebLkjuO0n0zY0l
 1eLIloU2DGtq6beExqYc8UsgMcnWb0NT/iy6K6cw0JvltLfcvIIYX9yBXGG6FOKgOydFIjQGl0e
 DAIgvig51LcA==
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id
 5a478bee46e88-38b277e6468mr27992983eec.14.1798376099377; 
 Sun, 27 Dec 2026 04:54:59 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 04:54:59 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Douglas Anderson <dianders@chromium.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] dt-bindings: display: panel: samsung,
 atna33xc20: Document ATNA60KJ02
Date: Sun, 27 Dec 2026 18:24:31 +0530
Message-ID: <20261227125433.396-4-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Samsung ATNA60KJ02 is a 16.0" WUXGA (1920x1200 pixels) eDP AMOLED
panel, found in the HP OmniBook 5 Laptop 16-bf1xxx. Like the other
panels in this binding, it uses the ATNA33XC20 power sequencing.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 .../devicetree/bindings/display/panel/samsung,atna33xc20.yaml   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
index 27536eeaed8..1f5548e6756 100644
--- a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
+++ b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
@@ -37,6 +37,8 @@ properties:
               - samsung,atna56ac03
               # Samsung 16.0" 3K (2880x1800 pixels) eDP AMOLED panel
               - samsung,atna60cl08
+              # Samsung 16.0" WUXGA (1920x1200 pixels) eDP AMOLED panel
+              - samsung,atna60kj02
           - const: samsung,atna33xc20
 
   enable-gpios: true
-- 
2.53.0

