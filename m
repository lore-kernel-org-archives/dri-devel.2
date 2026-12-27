Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969B0606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lbHiRgfp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB98F897D4;
	Sun, 27 Dec 2026 17:52:27 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8A1210E00E
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 12:54:47 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1d1abd4ecfdso2993616c88.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798376087; x=1798980887; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
 b=lbHiRgfpj8oBaRrXA7MBTqJOUCH6FRqCwujw9Pg++Jn7XcGdX7vATfwKfnDHoSn1XX
 fnMnwPUetzutCmzp6sH6ltxM8ejD0fzKVkC9StC4PQ5Do/g7bb7GApFFtlqS/ty1J0eU
 cIa+ndIGr7bPZfhQDewUq3YLL3HUrU/bUFNZHgtqTx/Pf0lt/Yi09ooOLslaWNfHf2zE
 IXAQcQ+zLcyv3y9z4wlFzjQ27/5au3/gD0LqDDOwyvZxdoIWGF+Q172bLqoRczozfMHF
 wdXwZXU0oV82z8GTM/esWn4zjtaaDD/4SvNm3fWFXSbA2IcOz4K5vKYR7PneuR3APBBg
 B8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798376087; x=1798980887;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
 b=P0dV8zuKL7MbrP2BN43cvDGDK+CaRDwh30dltmkZEuTX2FDKE6K/Iwtp7SK5YYq/np
 GczbcQRdakqwDb0SGc7FUzXX8MmXF4769uYYLFgZ69LN2miA2BAWdCHbiJbsKWt7k22v
 luqByRuPevQg1FL7tjp70DCSJ8v6Zh/MZkDvNuh9iDGSYR0MqdD7JZeoie6/5osl8E4S
 AOZbjOn76JE9UCOLAM9cW9xcim7B10SBoz/ZMNTiB3bNrGbnDqzMJQ/ff7XNrfZr+Zi5
 vk0k050gLoZ3H+wJVhY2QcMT1bYwI/LWssSdSj95H9yoj1krtTMuW/HcipyZa5vOy5W6
 TMPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFUTCacMoqO/Yz9w/e1RGB02ePDkLmhrpZMXaXXa43Sd9Mdq/s9UlGwthRcDWwZJHwN9W7CYrHo4CA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFmrERL/yn1H2ITb0+zYDqBS4qxQ8OvD7gZjXlVAiAtx7BagTNh
 ND6zj1NRVmMHDeK1TpCU87wqzoR5R1q1E7Fj/9nApftNQRGV0PF/oTVG
X-Gm-Gg: AZFdTZcwUQC/7kELpqNlcWVjoEseXjHcHw704G66cxOXc17GiZCU2myQUtezD7ReEKf
 C1nw67gXbChH2dkqdexyz/pn5OERsPE2o93xITLETTSdbzVwDAQ7hKDdj0SIVaYfswvB3FvA/Wa
 hDhrZambvRgJ8zmmgYNAl+wG9ivN+RfDx6fCK3WcVor+af0Munt3tyUZ/f1Lsyl+Huj1iqwnDbr
 RIug0UG5U0quVb9xd3hqeF1lFA3RbyT5XDf0KIZ08SuBoAy2CisBUT1IcIMilwRmaHPehbgyz28
 rRXNO1YgrojQ2tkedOEJ+tmNku+YSvoZ/NhV37fzaFJlRb5c+/nr43OCL7awQ8B6SSd5gWU46eH
 QlaYhXa/DL8Vk8G9tP7Km4K2vuSLeiCqvUpVI0ivch+/hO5rUHAa08EIgrLbSIY7rTC8y5somIz
 2E8weRErWh0JtgFnP2y+U7zUxy8hU/9FChLBxTwna8HfR69tTO+z/sILqjoeLtu/GJpZtXSoaY+
 qSc3UQZfQiuCUfM0joIDjRdFS+0Q94LDJ+1qRsbvM+zakvoLlBv3p7nVBuxgq7KVT2Dvl69sf18
 Wdypgse+TWyA9kViMPAAkSi0IHJLSXky31BYOW4h97bDaQTO7Sqfss5mbkHXCxq7xXfDxrDoe8c
 abYRXbasIBjVSHJGGRPEmG06wvA/VfDG3Z0zYA5AKCHSohKk4WcUi8aAz3i3vNQTFfgShT/VwqE
 4DrVEaq2pul4amSnSIPbd/5jOFlfsLP9A=
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id
 5a478bee46e88-38d16989053mr18633345eec.23.1798376086828; 
 Sun, 27 Dec 2026 04:54:46 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 04:54:46 -0800 (PST)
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
Subject: [PATCH 1/4] dt-bindings: arm: qcom: Add HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:29 +0530
Message-ID: <20261227125433.396-2-theflyingrahul@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the
Snapdragon X2 Elite X2E84100 (Mahua) SoC.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb00003..df6f046a38f 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-5-16-bf1xxx
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.53.0

