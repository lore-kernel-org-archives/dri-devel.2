Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C4B606A33E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:13 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABEF310F8C0;
	Mon, 14 Dec 2026 17:26:09 +0000 (UTC)
X-Greylist: delayed 1750 seconds by postgrey-1.36 at gabe;
 Mon, 14 Dec 2026 05:15:40 UTC
Received: from r502br.hmservers.net (r502br.hmservers.net [189.113.11.136])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64F2110E0B8;
 Mon, 14 Dec 2026 05:15:40 +0000 (UTC)
Received: from [177.10.225.7] (port=9530 helo=DellNote)
 by r502br.hmservers.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <gustavo.c.assis@deverity.com.br>)
 id 1xcxy9-00000005mYR-08IP; Mon, 14 Dec 2026 01:47:26 -0300
From: Gustavo Camillo <gustavo.c.assis@deverity.com.br>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Gustavo Camillo <gustavo.c.assis@deverity.com.br>,
 Gustavo Camillo <guto00741@yahoo.com.br>
Subject: [RFC PATCH 2/2] drm/nouveau/clk: use the current temperature when
 programming a cstate
Date: Mon, 14 Dec 2026 01:45:10 -0300
Message-ID: <20261214044510.30328-3-gustavo.c.assis@deverity.com.br>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214044510.30328-1-gustavo.c.assis@deverity.com.br>
References: <20261214044510.30328-1-gustavo.c.assis@deverity.com.br>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - r502br.hmservers.net
X-AntiAbuse: Original Domain - lists.freedesktop.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - deverity.com.br
X-Get-Message-Sender-Via: r502br.hmservers.net: authenticated_id:
 gustavo.c.assis@deverity.com.br
X-Authenticated-Sender: r502br.hmservers.net: gustavo.c.assis@deverity.com.br
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 61a8b84f1cff ("drm/nouveau/clk: Let nvkm_clk_tstate take a
temperature value"), other subdevs are expected to report temperature
changes through nvkm_clk_tstate(). Nothing calls it, so clk->temp stays
at its init value of 90 C forever. The cstate validity check and
nvkm_volt_set_id() both pass clk->temp to nvkm_volt_map(), so any VBIOS
voltage curve with a temperature term is always evaluated for a hot
chip.

On GK107 (Quadro K1000M), the vmap entries add 31.25 mV below 60 C.
With clk->temp stuck at 90, the 645 MHz cstate ran at 925 mV while the
chip was at 40-56 C. The VBIOS asks for 956.25 mV in that range.

Read the sensor in nvkm_cstate_prog() before choosing the cstate and
setting the voltage, so that the selection follows the VBIOS curve for
the actual temperature. Nothing changes when the sensor is unavailable.

This is not a complete fix: nothing re-evaluates the cstate when only
the temperature changes after programming. That would need periodic
nvkm_clk_tstate() calls with some hysteresis, plus nvkm_pstate_work()
re-running nvkm_cstate_prog() when only clk->temp changed. I am happy
to work on that if the approach is acceptable.

Tested on the Quadro K1000M with the GPIO VID quirk from the previous
patch (max VID 7). Setting pstate 0f at about 40 C now selects 585 MHz
at 925 mV, the highest cstate whose vmap voltage fits under the 925 mV
limit at that temperature, with no errors. glxgears runs at about 985
FPS, versus about 1058 at 645 MHz without this patch.

This patch was developed with an AI coding assistant (Claude Opus 5.5
by Anthropic). It found the missing caller, wrote the code and drafted
this description. I reviewed the result and ran the tests on my
hardware.

Fixes: 61a8b84f1cff ("drm/nouveau/clk: Let nvkm_clk_tstate take a temperature value")
Signed-off-by: Gustavo Camillo <guto00741@yahoo.com.br>
Signed-off-by: Gustavo Camillo <gustavo.c.assis@deverity.com.br>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c
index 1cb83ed..21c832e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c
@@ -166,6 +166,23 @@ nvkm_cstate_prog(struct nvkm_clk *clk, struct nvkm_pstate *pstate, int cstatei)
 	struct nvkm_cstate *cstate;
 	int ret;
 
+	/*
+	 * nvkm_clk_tstate() has no callers, so clk->temp otherwise stays at the
+	 * init default of 90C.  Vmap entries with temperature terms (e.g. extra
+	 * voltage below 60C on GK107) are then evaluated for a hot chip, and a
+	 * cold chip runs below the VBIOS voltage for the chosen cstate.  Use the
+	 * current sensor reading when programming a cstate.
+	 */
+	if (therm) {
+		int temp = nvkm_therm_temp_get(therm);
+
+		if (temp >= 0 && temp != clk->temp) {
+			nvkm_debug(subdev, "cstate prog: temperature %d -> %d C\n",
+				   clk->temp, temp);
+			clk->temp = temp;
+		}
+	}
+
 	if (!list_empty(&pstate->list)) {
 		cstate = nvkm_cstate_get(clk, pstate, cstatei);
 		cstate = nvkm_cstate_find_best(clk, pstate, cstate);
-- 
2.56.1

