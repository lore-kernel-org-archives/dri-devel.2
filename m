Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9608606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:51 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B05A410F8AA;
	Mon, 14 Dec 2026 17:24:50 +0000 (UTC)
Received: from r502br.hmservers.net (r502br.hmservers.net [189.113.11.136])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5958310E6B1;
 Mon, 14 Dec 2026 05:18:27 +0000 (UTC)
Received: from [177.10.225.7] (port=9530 helo=DellNote)
 by r502br.hmservers.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <gustavo.c.assis@deverity.com.br>)
 id 1xcxwe-00000005mYR-3Fns; Mon, 14 Dec 2026 01:45:54 -0300
From: Gustavo Camillo <gustavo.c.assis@deverity.com.br>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Gustavo Camillo <gustavo.c.assis@deverity.com.br>
Subject: [RFC PATCH 0/2] drm/nouveau: reclocking a GK107 with a PWM-flagged
 GPIO-VID volt table
Date: Mon, 14 Dec 2026 01:45:08 -0300
Message-ID: <20261214044510.30328-1-gustavo.c.assis@deverity.com.br>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On a Dell Precision M4700 with a Quadro K1000M (GK107, 10de:0ffc,
subsystem 1028:153e, VBIOS 80.07.52.00.19), reclocking does not work.
Every pstate change fails with:

  volt: couldn't set 887500uv
  clk: failed to raise voltage: -22
  clk: error setting pstate 1: -22

and the core stays at 405 MHz. The cause is that the voltage table
(v0x50) is flagged as PWM, while the board actually uses three GPIO VID
pins and has no VID_PWM GPIO. nouveau falls back to GPIO mode with an
empty VID list (max_uv 312500), so every cstate is rejected. Patch 1
has the details, the evidence from the VBIOS and BAR0, and an opt-in
quirk that builds the VID list from the table.

While validating that, I found a second, generic problem: nothing calls
nvkm_clk_tstate(), so clk->temp stays at 90 C forever. VBIOS voltage
curves with a temperature term are therefore always evaluated for a hot
chip. On this GK107 that means 31 mV less than the VBIOS asks for below
60 C. Patch 2 is a minimal fix.

Both are sent as RFC:
 - Patch 1 depends on a 12.5 mV/unit reading of the voltage table
   entries that I could only infer. It lines up with the vmap-derived
   pstate voltages and the hwmon readback, but not with the vpstate
   base clock: 850 MHz would need about 1.025 V according to the cstep
   and vmap tables, above the 925 mV table maximum. If anyone knows how
   this table variant is meant to be read, I'd appreciate a pointer. I
   can also test a different approach, for example treating the voltage
   as fixed when vid_nr == 0.
 - Patch 2 does not re-evaluate when the temperature changes later.

Results on this machine (kernel 7.4.0-rc5, Mesa 26.3.1), with both
patches and nouveau.config=NvVoltGpioQuirk=7:

  07: core 270-405 MHz memory 810 MHz
  0f: core 270-645 MHz memory 1800 MHz AC DC *
  AC: core 585 MHz memory 1800 MHz      (chip below 60 C)

  - hwmon in0: 837 mV at 07, 925 mV at 0f
  - offscreen FP32 ALU throughput: 07 -> 0f ratio 1.445 (core clock
    ratio 1.444); fill rate 3.85 px/clk at both pstates
  - 90 s combined GL + Vulkan load: peak 56 C, no errors

Relevant VBIOS bytes, so the tables can be checked without the dump:

  BIT 'P' -> voltage table @ 0x8656 (v0x50, hdr 0x1d, 8 x 4 bytes):
    50 1d 04 08 01 03 07 10 00 01 34 df 0a 00 30 8c
    11 00 4a ac 04 01 6a 18 00 00 00 c0 00
    00 43 00 80  01 44 80 80  02 45 00 81  03 46 80 81
    04 47 00 82  05 48 80 82  06 49 00 83  07 4a 80 83

  GPIO table @ 0x5b53 (v0x41), the VID entries; there is no 0x81:
    0b 04 00 00 4f   line 11, func 0x04 (VID0)
    05 05 00 00 4f   line 5,  func 0x05 (VID1)
    06 06 00 00 4f   line 6,  func 0x06 (VID2)

I can send the full VBIOS dump off-list (93696 bytes, sha256
a609e37f8eda4b5fc4e74c7de1a7dd87fce7431426cbd2422d2818a0ca796df0),
my decoder scripts or an mmiotrace, and I'm happy to test patches.

Disclosure: I used an AI coding assistant (Claude Opus 5.5 by
Anthropic) for this work. It decoded the VBIOS tables, found both
problems, and wrote the patches and drafts of these messages. I
reviewed everything and ran all of the tests on my hardware.

Gustavo Camillo (2):
  drm/nouveau/volt/gk104: add opt-in GPIO VID quirk for PWM-flagged
    tables
  drm/nouveau/clk: use the current temperature when programming a cstate

 .../gpu/drm/nouveau/nvkm/subdev/clk/base.c    | 17 +++++
 .../gpu/drm/nouveau/nvkm/subdev/volt/gk104.c  | 76 ++++++++++++++++++-
 2 files changed, 90 insertions(+), 3 deletions(-)

-- 
2.56.1

