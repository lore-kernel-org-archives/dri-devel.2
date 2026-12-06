Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFBA606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YyhXRzCS;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wm7IFhpH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YyhXRzCS;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wm7IFhpH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65FCC10FBB6;
	Tue,  8 Dec 2026 15:43:23 +0000 (UTC)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE57A10E218
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 13:13:04 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 78DAD1F45A;
 Sun,  6 Dec 2026 13:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796562783; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=OFC/1zS2N4ji4AYFvk3QNDYObUMQz22EEpXirtIklEE=;
 b=YyhXRzCSoRj9CIFmelG4w2sWgSnpMeTE9xOH6W7KivSq+AxbWCdcw7U+eAHDhp5JW2rkkZ
 cIpDJJfS6Y/y/a1Xc1VUJ1c0aMZfi7cO1qrWZ9U4SNct/qXPT6GHLaIsH/u9Q1oDmOwvd5
 Pol9hQDh0WEMiIrVsoEhXXFEH6n653g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796562783;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=OFC/1zS2N4ji4AYFvk3QNDYObUMQz22EEpXirtIklEE=;
 b=Wm7IFhpHWR0VJkUtGd2KYzVpI2UATKZtW4sIeyfjEBY4wz+Wl0CFMhhQ5V5DmWVPHAralm
 xqfANF4uWopF9gDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796562783; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=OFC/1zS2N4ji4AYFvk3QNDYObUMQz22EEpXirtIklEE=;
 b=YyhXRzCSoRj9CIFmelG4w2sWgSnpMeTE9xOH6W7KivSq+AxbWCdcw7U+eAHDhp5JW2rkkZ
 cIpDJJfS6Y/y/a1Xc1VUJ1c0aMZfi7cO1qrWZ9U4SNct/qXPT6GHLaIsH/u9Q1oDmOwvd5
 Pol9hQDh0WEMiIrVsoEhXXFEH6n653g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796562783;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=OFC/1zS2N4ji4AYFvk3QNDYObUMQz22EEpXirtIklEE=;
 b=Wm7IFhpHWR0VJkUtGd2KYzVpI2UATKZtW4sIeyfjEBY4wz+Wl0CFMhhQ5V5DmWVPHAralm
 xqfANF4uWopF9gDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 235EB1352B;
 Sun,  6 Dec 2026 13:13:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id KcbcOl5fFWuseAAAD6G6ig
 (envelope-from <chrubis@suse.cz>); Sun, 06 Dec 2026 13:13:03 +0000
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
Subject: [PATCH v1 0/2] Add support for Sitronix ST75256 LCD panels
Date: Sun,  6 Dec 2026 14:13:13 +0100
Message-ID: <20261206131330.1754178-1-chrubis@suse.cz>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cyril Hrubis <metan@ucw.cz>

Adds driver and bindings for Sitronix ST75256 LCD panels over SPI.

Cyril Hrubis (2):
  dt-bindings: display: sitronix,st75256: Add DT schema
  drm/sitronix: Add driver for Sitronix ST75256 LCD panels

 .../bindings/display/sitronix,st75256.yaml    | 113 +++
 MAINTAINERS                                   |   7 +
 drivers/gpu/drm/sitronix/Kconfig              |  15 +
 drivers/gpu/drm/sitronix/Makefile             |   1 +
 drivers/gpu/drm/sitronix/st75256.c            | 879 ++++++++++++++++++
 5 files changed, 1015 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/sitronix,st75256.yaml
 create mode 100644 drivers/gpu/drm/sitronix/st75256.c

-- 
2.51.0

