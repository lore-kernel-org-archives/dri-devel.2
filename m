Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0B6606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M3Kku61S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A935910FC35;
	Tue,  8 Dec 2026 15:44:19 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FE6F10E417
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:03:05 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1852117f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 01:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796634183; x=1797238983;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xptdYMeehcHi3V8fZrTWJy772+ykfY8TN/h0jVWlrfM=;
 b=M3Kku61SilsnbF0F7GTwDcG58/w0loIDLRwVeAwz7VTakjtWYnzgazYxj4tXVThUWy
 99WkPopfY2J4bppCV/fUCD/lXPK9JmgRZ26bKj3zEXqTxZhRn4k29iu3A2kp9iHH8xni
 U2LDe4DLw1gy/nEXSCRfwFmOhcXg+/ym/8CLO3tfAjog+xNmbTOqclixxdrxno/rj387
 rqN1YRO560B3POWjSRItXGkiZN55dI8TpfJt7jG3k7FR/r+Heq/ovlAcCV1woGI3F6kR
 raM5jtHBXYq7iDYNgt9ZPjgjKEPG33Rhmo2blo1CP/LylcpnpOv9L0xXyKgijeC1nu7I
 sibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634183; x=1797238983;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xptdYMeehcHi3V8fZrTWJy772+ykfY8TN/h0jVWlrfM=;
 b=VlYE0pzejM3eSM3gJz5TqAmEaykuY7v+TJ8d0WILY9sX/B80aGy4GWyrT/2hKIg+7k
 aipKmkDJp+5AswNAFfSO/sgVIhPY+jaKI/2VqyQyWrq7UNyAROLyfnRUbopvpPPnZb6b
 o16tx8Bp1H16XhZkCJzKCJDkSBzacysK+NP0ggha2mYb+W10S2wwZQB84Wnjvl8B/IvO
 9zfjC1b5Ww3agqdpWiWY/FJP3ApHE/BjNVjETEMGGKP0nqT4y7XjgVrxP3Ad6JuwOEVK
 Jjjd3hM3+7z22uIpcZd7X/aXIviKbwbra7b0RxCdIvcGyt8V2f26Uzutu6rCqj4pCNlN
 pZYg==
X-Gm-Message-State: AB4q+uGb0lG3E/tW50FgpVteFWff0VYnzXr7dcUJ2ZCpoPmL/e8pDBLe
 MQBGYDPuHYVDkSj4YF04UXZVlDXMCghjTwqUhuQxgxFQWOOStm2FLGPIGPlDp475+3w=
X-Gm-Gg: AZFdTZfkFviTyiTqT2NRpAuMavqy9sbVXh3J7ee1VSmttyf56MIvQC9tdrJtj82s+My
 dez8O4TYEYCNA5tejPBePHTAPYqOwhN316IQpiSSnMUKM304+hLi780al6Su7diEC3WBJKdtGUn
 lQ8M/EPRDvRgl4DyqJWrT5F+8lUqDxbewHeOsQx/nFvYAPaZ/gKyVBV7g+257GxhpZEks+/9noa
 WO8W4+nMsM5+gKHZXOFlrJFxS3zQpxuAbPp50h+Jomo8jjuKKPA8xBUULY1eBil3IT1DbSAQ6vq
 xfUZMEE3sS08fnpZhjYeY+6usp/yEuTB2wQ2Oj63kohXeCYF8rtd1xvvnBbgWVy39JRIsXwc+/1
 YvwFS1KR1mZbMM4L1lp6hexidxHEkacLgTqze9pvQxYG8m2P21r87cE6K9MvPpnCbTelKRdYkTk
 j8eEcUOpLr/RJIWiF4wcKhTCyTHoXulYRe3QkQpqoUZdlnwcDX8s2Hzjo9NNmoy3d63+4Ao4Ugo
 HlVkg6tHV1F1qcqLVWHiCvsLocHO26C4ea8bh6X27WCDovY7w6bO5WaZm6UHTpk1DZQr+2hZ2iB
 /XUTdKbZttWvoh+vh9zvDYaqtkvjqdMo6wO/CXFxv1DSMbHcE8/la/5ELNGHFbXNzvZwo83NX1+
 f/w7RXK0vZw==
X-Received: by 2002:a05:6000:45c1:b0:4a7:518f:bec2 with SMTP id
 ffacd0b85a97d-4d1e909aff5mr10802107f8f.28.1796634183267; 
 Mon, 07 Dec 2026 01:03:03 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net.
 [83.150.40.162]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e06sm22654124f8f.24.2026.12.07.01.03.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 01:03:02 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 0/2] drm/panel: simple: Add Youritech ET050WV05 5" LVDS panel
Date: Mon,  7 Dec 2026 10:02:40 +0100
Message-ID: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Device Tree binding and panel-simple driver support for
the Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel, along with
the Shenzhen Youritech vendor prefix.

The panel has been tested on bytesatwork hardware.

Frank Obergfell (1):
  dt-bindings: display: panel: Add youritech ET050WV05 5" LVDS Panel

Stephan Dünner (1):
  drm/panel: simple: Add Youritech ET050WV05 panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 30 +++++++++++++++++++
 3 files changed, 34 insertions(+)

-- 
2.47.3

