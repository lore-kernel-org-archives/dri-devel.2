Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13D7606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWcs56S+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3424110EC03;
	Wed, 30 Dec 2026 10:09:47 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22A0310E6EB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:24:15 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f717c96531so37999955ad.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798557855; x=1799162655; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9vpdx6fNnzt1QoXdeCnZvi7KPirmhG1zonF3eNT6hbA=;
 b=VWcs56S+IMxUhlY1ok1kXzPgNlcE699TNBRFGkkVqBhUyVNevLXU8SUQiOHuSD82b2
 Je8BaPPkf+OoywbiajsoNhhPyVLfXvPAnZDCrFuAejnksnkIzzJeZYmOrKjAKAQeEabY
 6rthsoy9tbXu/7vXF3xR9ptnxAJfdug27JMLrUgt57Du+6p9yXdE8OaB33sBy+wySDmG
 3uBuq5hcItQ0Gs+sgNd7zVUnF4QUlz3SzVEO7PHgp4LSwYq8jqmBttvrHXO4ZknHJb4T
 M+/QD3/IrE85bNcK5aXrmE818YjK73UVeVIoMSMbMFkvANspAhgu+sWfdgSaTHmpErav
 ElLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798557855; x=1799162655;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9vpdx6fNnzt1QoXdeCnZvi7KPirmhG1zonF3eNT6hbA=;
 b=FQxB/qPJqg0hpLLje7peQl+n8GoWmmhaoSa2PE1JxVdPQ1opsTiShXQGLFQfc6K0Ed
 MiuBNT26apd0a4KDGPO09PzivXPC1IoQLc+tdCirTBRInktpalzM7vMurnJeZyGkjlM4
 Rr6Otcn5CIwpuTpuI6im0fwyGxaJJLABnp+OijJjsoFO1YCPpRaVZIS9WW7ZGKmfhMn9
 Y5hZepelerLDpiSYe4W9ctylmM0sJPWX80IvsCH8te098xRd2t7KGgkR1/YUpScWZIwM
 HD7YymnUc1MBTapOlERjeH7EFIVYxuzIBQYgpbqN9gxCJJdZr0wNvABBVSNeQWmTS3xr
 /0Rw==
X-Forwarded-Encrypted: i=1;
 AL+hErG6XtgujKcjTxPJHNckMaFaNx+pLykNpZuF0L7d2Q/xlSHbDjcOJ3O6TayqinheSiMRYlzXlEY1B40=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGVPtiWETm29WRoQoBT6OucVGhpD9/G+s6WwyfkaWNxuzqCHJLW
 Q7dZMlPDfq/hM65dWROGKGI3Z+dhZWRsRkshrbsvy4JdirDgaMycAM5f
X-Gm-Gg: AZFdTZe56SFCSW3RUPFjHy41IO1W+708JPGR6gb634zv/Ex87lUSCQUbN1+Da6pcZMD
 eBOsLwtVlUeD6snO/KDFhVxcgBxKZPvzpC5RogY07nyF2/8EUKVcwE/zc3imu8zGSW4UOSvDO9C
 TbbqqbdBYJzz3U8VY1TtJr0OMdxw/UlePCJtei1kVO7fSqJb3l8bjY3V1Td7V+NQc6OL9kc/oqP
 BPLTU3o1rPunAkdQIKHG9iXwJ4kKLqShCOH8X0q2SxCA20CkQy9hv94Qa6MCXqKnZwEVAg9f+qd
 ERb7eaPG06fMYQ2+n+fNTmIYmotpqz7Cq170WqK80ZcGHvGrCTv4G0HdQYXNuBIrEf9wg0oNWJD
 PjHpX31YoJfPGCVkmHtsC07ix6/zp4ults6I70IGZODeWU9XMJgSkRd+N8HbeNetOcEK3Yzsbs0
 UeQOnZ8fHFZwN6krpXrmyFOvxWGDY1CRahiJuYzN8WrgVOfkse0ka6ca702jLNYqhIjqedPQMNF
 kq28OASNH2DhO9wLQUwW+p3nzvDTd46420SPkaT8zFuvlUvOd9sl2rJMf+V5hzXWBf94g2WSfos
 BbFDIk/ImJmLkJGmTIqymUNSzFlrdWa3/10dBRCBt47uJA==
X-Received: by 2002:a17:902:f712:b0:2f5:9a67:c169 with SMTP id
 d9443c01a7336-2f77214aa91mr164575885ad.50.1798557854545; 
 Tue, 29 Dec 2026 07:24:14 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19dcd3sm208660235ad.11.2026.12.29.07.24.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:24:14 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/bridge: sii902x: release endpoint node in
 sii902x_probe()
Date: Tue, 29 Dec 2026 22:23:58 +0700
Message-Id: <20261229152359.1561993-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229152359.1561993-1-congnt264@gmail.com>
References: <20261229152359.1561993-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sii902x_probe() looks up the port@0 endpoint node via
of_graph_get_endpoint_by_regs() to read the "bus-width" property, then
overwrites the pointer with the port@1 endpoint without releasing the
reference.

Call of_node_put(endpoint) after reading "bus-width" to avoid leaking
the device node reference.

Fixes: d284ccd8588c ("drm/bridge: sii902x: Set input bus format based on bus-width")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 6eaf70aeb0e3..7620116d1a3c 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -1190,8 +1190,10 @@ static int sii902x_probe(struct i2c_client *client)
 
 	sii902x->bus_width = 24;
 	endpoint = of_graph_get_endpoint_by_regs(dev->of_node, 0, -1);
-	if (endpoint)
+	if (endpoint) {
 		of_property_read_u32(endpoint, "bus-width", &sii902x->bus_width);
+		of_node_put(endpoint);
+	}
 
 	endpoint = of_graph_get_endpoint_by_regs(dev->of_node, 1, -1);
 	if (endpoint) {
-- 
2.25.1

