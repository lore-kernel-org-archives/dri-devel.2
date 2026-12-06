Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6865606A336
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vnhZTYud;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NLXBbgbu;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vnhZTYud;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NLXBbgbu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9407110FC3E;
	Tue,  8 Dec 2026 15:44:25 +0000 (UTC)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9D8810E218
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 13:13:26 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 563221FB4F;
 Sun,  6 Dec 2026 13:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796562805; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fjnHQ+wYJnbBjXbYziwenBIGDVhl1rssqUjVshGX7KU=;
 b=vnhZTYudm6vcnDf8yVbUiRmL6gVtQ2phaUZ8REHPgeBxNqdTCVYlSETOTnxHhZE+swoy7u
 Q9+w1XKGH56e/NwbjVqQhabMPVpdSqgzo5Sre8XcYV5UzO9v8DlOo02bqnMg1VAEfWDin6
 fJaeWaIHpzk2YVtz6hrEP+j4dP64hqs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796562805;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fjnHQ+wYJnbBjXbYziwenBIGDVhl1rssqUjVshGX7KU=;
 b=NLXBbgbuPydFYi8v7QjMSMGPzu2dw99kPEgWYjoxAMMUwtROUnH9czGS+1KQlqSYYmoBwy
 4m4dYWjtQUUSdXBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796562805; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fjnHQ+wYJnbBjXbYziwenBIGDVhl1rssqUjVshGX7KU=;
 b=vnhZTYudm6vcnDf8yVbUiRmL6gVtQ2phaUZ8REHPgeBxNqdTCVYlSETOTnxHhZE+swoy7u
 Q9+w1XKGH56e/NwbjVqQhabMPVpdSqgzo5Sre8XcYV5UzO9v8DlOo02bqnMg1VAEfWDin6
 fJaeWaIHpzk2YVtz6hrEP+j4dP64hqs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796562805;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fjnHQ+wYJnbBjXbYziwenBIGDVhl1rssqUjVshGX7KU=;
 b=NLXBbgbuPydFYi8v7QjMSMGPzu2dw99kPEgWYjoxAMMUwtROUnH9czGS+1KQlqSYYmoBwy
 4m4dYWjtQUUSdXBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 23F6C1352B;
 Sun,  6 Dec 2026 13:13:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id oN+jAHVfFWvLeAAAD6G6ig
 (envelope-from <chrubis@suse.cz>); Sun, 06 Dec 2026 13:13:25 +0000
From: Cyril Hrubis <chrubis@suse.cz>
To: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Cc: lars.rask@axis.com, Cyril Hrubis <metan@ucw.cz>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Marcus Folkesson <marcus.folkesson@gmail.com>,
 Iker Pedrosa <ikerpedrosam@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v1 1/2] dt-bindings: display: sitronix,st75256: Add DT schema
Date: Sun,  6 Dec 2026 14:13:14 +0100
Message-ID: <20261206131330.1754178-2-chrubis@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206131330.1754178-1-chrubis@suse.cz>
References: <20261206131330.1754178-1-chrubis@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-10.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; SUSPICIOUS_RECIPS(1.50)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; MID_CONTAINS_FROM(1.00)[];
 R_MISSING_CHARSET(0.50)[]; NEURAL_HAM_SHORT(-0.20)[-1.000];
 MIME_GOOD(-0.10)[text/plain]; ARC_NA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 FREEMAIL_CC(0.00)[axis.com,ucw.cz,linux.intel.com,kernel.org,suse.de,gmail.com,ffwll.ch,redhat.com,vger.kernel.org];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCPT_COUNT_TWELVE(0.00)[16];
 MIME_TRACE(0.00)[0:+];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
 TAGGED_RCPT(0.00)[dt]; RCVD_TLS_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; FROM_HAS_DN(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; TO_DN_SOME(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.30
X-Spam-Level: 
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cyril Hrubis <metan@ucw.cz>

Add a binding for the Sitronix ST75256, a controller for monochrome and
4-level grayscale dot matrix LCD panels with up to 256 segment and 162
common lines, connected over 4-line SPI with a separate data/command
line.

The panel is described the same way as for the Sitronix ST75156 and
ST7571 controllers, the resolution with panel-timing and the physical
size with width-mm and height-mm. The LCD operating voltage (contrast)
is panel specific and required, the gray levels for the grayscale mode
are optional.

Signed-off-by: Cyril Hrubis <metan@ucw.cz>
---
 .../bindings/display/sitronix,st75256.yaml    | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/sitronix,st75256.yaml

diff --git a/Documentation/devicetree/bindings/display/sitronix,st75256.yaml b/Documentation/devicetree/bindings/display/sitronix,st75256.yaml
new file mode 100644
index 000000000000..a4486507f774
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/sitronix,st75256.yaml
@@ -0,0 +1,113 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/sitronix,st75256.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Sitronix ST75256 Display Controller
+
+maintainers:
+  - Cyril Hrubis <metan@ucw.cz>
+
+description:
+  Sitronix ST75256 is a driver and controller for 4-level grayscale and
+  monochrome dot matrix LCD panels with up to 256 segment and 162 common
+  lines. The panel is connected over a 4-line SPI interface with a separate
+  data/command line. The panel is described in portrait orientation, i.e.
+  the width is along the common lines and the height along the segment lines.
+
+allOf:
+  - $ref: panel/panel-common.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: sitronix,st75256
+
+  reg:
+    maxItems: 1
+
+  spi-max-frequency:
+    maximum: 12500000
+
+  reset-gpios:
+    maxItems: 1
+
+  dc-gpios:
+    maxItems: 1
+    description: Data/command selection (A0) line.
+
+  backlight: true
+  width-mm: true
+  height-mm: true
+
+  panel-timing:
+    description:
+      Only hactive and vactive are used and describe the panel resolution.
+      The hactive has to be a multiple of 8 up to 160, the vactive up to
+      256. The remaining timings are not applicable and should be zero.
+
+  sitronix,vop:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 0x55
+    maximum: 0x168
+    description:
+      LCD operating voltage (contrast) setting, V0 = 3.6V + vop * 0.04V. The
+      optimal value depends on the panel. It is added to the panel specific
+      offset programmed into the controller OTP by the panel manufacturer.
+
+  sitronix,gray-levels:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    items:
+      - description: Light gray level
+        maximum: 0x1f
+      - description: Dark gray level
+        maximum: 0x1f
+    description:
+      Gray levels used in the 4-level grayscale mode. If not present, values
+      calibrated for the JLX256128 and JLX256160 panels are used.
+
+required:
+  - compatible
+  - reg
+  - reset-gpios
+  - dc-gpios
+  - width-mm
+  - height-mm
+  - panel-timing
+  - sitronix,vop
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        display@0 {
+            compatible = "sitronix,st75256";
+            reg = <0>;
+            spi-max-frequency = <12500000>;
+            reset-gpios = <&gpio 17 GPIO_ACTIVE_LOW>;
+            dc-gpios = <&gpio 25 GPIO_ACTIVE_HIGH>;
+            backlight = <&backlight>;
+            width-mm = <40>;
+            height-mm = <64>;
+            sitronix,vop = <284>;
+
+            panel-timing {
+                hactive = <160>;
+                vactive = <256>;
+                hback-porch = <0>;
+                hfront-porch = <0>;
+                hsync-len = <0>;
+                vback-porch = <0>;
+                vfront-porch = <0>;
+                vsync-len = <0>;
+                clock-frequency = <0>;
+            };
+        };
+    };
-- 
2.51.0

