Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEA8606A688
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=a+S6N4ix
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FA7610FF7A;
	Wed,  2 Dec 2026 09:09:35 +0000 (UTC)
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
 by gabe.freedesktop.org (Postfix) with ESMTP id 0B43810E00B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-ID:MIME-Version:Content-Transfer-Encoding; bh=JFcr4VTnEH
 kQAgBmaE21oR7holR3X+Gjr2fAZ5FRpng=; b=a+S6N4ixjQ4Xh2oToWpfWi6QDG
 KElYi1z8AOOvyws1JtvB2H6ohPHBsNQ3un6oCSNyMzplDS/oZcnGS6/A6klEWWMy
 igqmTKZZ9EGB/jPr9JX/Bx2QddRmJFFye0L8OTdSTnUKGqRx9W2ub9G4oubQOx5F
 ug9bO710VwYFfTQ14=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
 by mailimap2024 (Coremail) with SMTP id 3pYKCgDHST434A9rIyQcAQ--.752S2;
 Wed, 02 Dec 2026 17:09:11 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] drm/panel: novatek-nt36536: add 40/24 Hz modes,
 fix lifecycle
Date: Wed,  2 Dec 2026 17:09:07 +0800
Message-ID: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgDHST434A9rIyQcAQ--.752S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KFW3tF47ur1rZFyUZF13Arb_yoW8Gry5pr
 Zxtr9IkFWDA3y2yan3A3WxWFWfAa1IyF9rJF45Ca4UZ3WUuFZ0ya93G34YqF98Krs7ZFnx
 tFnrJFykua4DAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUkvb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
 C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
 0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Gr0_Cr
 1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r1q6r43
 MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
 0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
 wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJV
 W8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAI
 cVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07j0HqcUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAwsT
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v3:
 - patch 1: reorder the 40 Hz mode so the list stays highest to lowest
   (120/60/40/30/24); patches 2-4 are unchanged since v2
Changes in v2:
 - patches 2-4: add Fixes: and Cc: stable, the bugs are in the driver
   since it was merged in v7.3
 - patch 4: state in the commit message why the guard is not moved into
   drm_panel_enable(): that function is void and "prepare never called" is
   indistinguishable from "prepare failed", so panels whose bridge ops do
   not call drm_panel_prepare() would be skipped as well

The 40 Hz and 24 Hz modes were measured on the panel. The lifecycle fixes
are build-tested and boot-tested on one board using this panel, not on
others.
*** AI-assistance disclosure ***
Prepared with the help of an LLM coding assistant. The author reviewed
every line, checked each claim against the source tree and ran the gates
quoted above; the design decisions and any errors are the author's.


Qianhui Xu (4):
  drm/panel: novatek-nt36536: add 40Hz and 24Hz modes for CSOT
    PP8807HB1-1
  drm/panel: novatek-nt36536: finish setup before attaching DSI devices
  drm/panel: novatek-nt36536: power off on any prepare failure
  drm/panel: novatek-nt36536: reject enable when prepare failed

 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 74 +++++++++++++++----
 1 file changed, 58 insertions(+), 16 deletions(-)

-- 
2.53.0

