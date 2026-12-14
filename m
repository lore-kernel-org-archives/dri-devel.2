Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AE3606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUD9YGX+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 682A010EBB9;
	Mon, 14 Dec 2026 02:10:26 +0000 (UTC)
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com
 [209.85.160.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AF0910EBB9
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 02:10:20 +0000 (UTC)
Received: by mail-oa1-f46.google.com with SMTP id
 586e51a60fabf-4ada9579947so1713240fac.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797214219; x=1797819019; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
 b=HUD9YGX+aENo+B+YiZCNZznz0IfzJnwDRiQR/KOFZRuzJUaKUAJukqDTCAmvcGFqrv
 Y9iB5E1mJGALLCS5QdiR+/JBq4KYDod40GaqTVzzUytIXG5Lu136YE2i/OUpVDbDgiMM
 jjl4BohcC5tWjinVAHTsNPhFEOlKV9BTFuKu8GfAgFrowfXIOkNu8V5ny2yeTg1tOpAs
 0KVJRnHCCybgCLVkwzzgeBgxgjcfV2LBr6HC1POPJQnYkR0qxrY2FFQduRJKdPEQXAmT
 cCf6RgFF6o0uFoEm9r93jZtsQtSC+6fAnWcArtgm+T8L2Wb0AeRdbaR7NELdfktTVbWY
 kcnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797214219; x=1797819019;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
 b=2RKnCDXJ1hdnyx3/o2RBPL7dwQ1Qaong3uCs/ZODVp3UGdDDDsaQABLrWiIbmyI+zp
 s20iFeeaKDxNT+vM1UEHGGHEqrCgVX+TGB6RWKQSB72aEIxDjafqZFdIUcc8nvccerCr
 rDlRy2cLZ8mWhK4L+Nom0+KgFv1szkofowroAR5ozxXCJYFeTJbFIib44jl4VH8ttf/h
 /ZQo8Z69vj8iaqs2xL7hs/WLZM600TTkNcYmvdQb55SAlafpbZGZPXvncIWrbabyNe0W
 NCzmEYRCjfPyG8Ayjiu3TGtc6NjzNVZkeiLoYSBqou1J5NPbVDnb81/ZDtx9QFSsCARf
 LiNA==
X-Forwarded-Encrypted: i=1;
 AL+hErGikQnKCHrhYOcHRR+93AVZr3Jq3RwoairFnsSCKAQ3dU9AJNWo4kKMHOu2z0feQOcnRbsoP4u/c+s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9kssz1IFLD7fhMRc8IcoxKW2UKnWPp6U9iaj1M8boxUta3xZK9
 knWnj3QBhdjvL5Poz9kSyzm8oo/wkxqHm+JurRoBAj5OuucbS3zxxFFS
X-Gm-Gg: AZFdTZcFEH6aNVbTWjXBjIOf+HZiIFBQV0zkZ9eqg+rM1OwZKIYcJJMifS0hlS+udu8
 mi94O7qXQb+2Vi2ecOafimAjQODSbulJBs2wRdfIhnTSkDp0jBl5fntfY5EwF8XijZla/Lzwa8c
 YB8bPQ4A5QrfAob04Xd4eiKN7lCe26H9cvehUOkHu4qLgVmohxAAdZQO9DOod1YVzla5rvAJzPu
 QRgNIru6zmAMLySHb85Zf6UekI3+YkxtnfPjylrJ1rMwyrMP3reWAAeRWzuni7jqBLBgZlQI0Y+
 zLHWws1ZZokK+045yXJBSBUtzmn0ydc/8ktm+SNP1XK7TXGmsxAnFtIH9Ys+LV3yGoFrth5Jc9w
 aY3owa++Nby8ejXYM3qW8gf2kSLhdvFefZLBWNLk9AGtatp+fEdjAnjFsUSWxBkekeSUnKhZEUK
 DwXeiOUgMIhIGZoWxM5TEC8VLbMRN4wAZjhLpwZ8XifEQpviH8V89sKQlUasZCi0QHvQ9nj9Hw9
 OdVDYOtlPeDH2ynd5oiHPQXurVTRTTbZKFpfPx2+eVHcrbqc3px6vUJav3emyYJ4JF+VPyLBDOO
 lOn6rhzFt+Go/22CYRqojH6hqOqY7AHqMqmZ0WJsJvqK1KF5c9gjNz4KKCOQ/U2Ayu/IDOZNEgS
 u7Pj6HdOswcfTmOeZeUnSfArVl5Gpxenh5F7hzyYcCcCES89FzNY=
X-Received: by 2002:a05:6870:2c8f:b0:494:988d:1a50 with SMTP id
 586e51a60fabf-4fef42e3e7cmr4594574fac.30.1797214219512; 
 Sun, 13 Dec 2026 18:10:19 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4ff5ba8c856sm3928046fac.14.2026.12.13.18.10.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 18:10:19 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Krishna Manikandan <quic_mkrishn@quicinc.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>,
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
 David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS
 compatible
Date: Sun, 13 Dec 2026 21:10:15 -0500
Message-ID: <20261214021015.2367509-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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

Applied to for-next branch, thanks.

[3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
      commit: 7045c2c5d3eb

Best regards,
Jassi
